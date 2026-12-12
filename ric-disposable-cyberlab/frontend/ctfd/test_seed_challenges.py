import re
import unittest
from urllib.parse import unquote
import json
from pathlib import Path
from unittest.mock import patch

import seed_challenges


class PracticeImportTests(unittest.TestCase):
    def test_feedback_routes_cover_the_hosted_numbers(self):
        root = Path(__file__).resolve().parent
        home = (root / "pages/index.html").read_text(encoding="utf-8")
        page = (root / "pages/feedback.html").read_text(encoding="utf-8")
        self.assertIn('href="/feedback"', home)
        choices = re.findall(r'<option value="/challenges#([^"]+)-(\d+)">([^<]+)</option>', page)
        self.assertEqual([int(key) for _, key, _ in choices], list(range(1, 26)))
        for fragment, key, title in choices:
            self.assertTrue(title.startswith(f"{int(key):02} - "))
            self.assertEqual(unquote(fragment), title)
        template = root.parents[2] / ".github/ISSUE_TEMPLATE/cloudx-feedback.yml"
        self.assertTrue(template.is_file())
        self.assertIn(f"issues/new?template={template.name}", page)
        self.assertNotIn("<form", page.lower())

    def test_all_catalog_numbers_map_to_unique_flags(self):
        entries = []
        for filename in ("challenges.json", "expanded-challenges.json"):
            entries += json.loads(Path(__file__).with_name(filename).read_text())
        flags = seed_challenges.practice_flags(entries)
        self.assertEqual(len(set(flags.values())), 25)
        with self.assertRaises(ValueError):
            seed_challenges.practice_flags(entries + entries[:1])
        with self.assertRaises(ValueError):
            seed_challenges.practice_flags([{"name": "26 - Unknown"}])

    @patch("sys.argv", ["seed_challenges.py", "--url", "https://ctf.example"])
    @patch("getpass.getpass", return_value="dummy")
    @patch.object(seed_challenges, "api")
    def test_existing_numbers_skipped_and_new_flag_matches(self, api, _):
        api.side_effect = [[{"id": 1, "name": "01 - Older title"}, {"id": 2, "name": "02 - Old"}],
                           {"id": 3}, {}, {"id": 1}, {"id": 2}, {}]
        seed_challenges.main()
        writes = [c.args for c in api.call_args_list if c.args[2] == "POST"]
        self.assertEqual(len(writes), 5)
        self.assertEqual(writes[0][4]["state"], "hidden")
        self.assertEqual(writes[1][4]["content"], seed_challenges.practice_flags(
            [{"name": "03 - AWS"}])["03"])


class OrderedHintTests(unittest.TestCase):
    @patch.object(seed_challenges, "api")
    def test_hint_two_and_solution_require_prior_unlocks(self, mocked_api):
        mocked_api.side_effect = [{"id": 101}, {"id": 102}, {"id": 103}]

        seed_challenges.create_ordered_hints(
            "https://ctf.example", "token", 42,
            ["first hint", "second hint", "third hint"],
            "complete solution",
        )

        payloads = [call.args[4] for call in mocked_api.call_args_list]
        self.assertEqual([p["cost"] for p in payloads], [5, 10, 20])
        self.assertNotIn("requirements", payloads[0])
        self.assertEqual(payloads[1]["requirements"], {"prerequisites": [101]})
        self.assertEqual(payloads[2]["requirements"], {"prerequisites": [101, 102]})
        self.assertEqual(payloads[1]["content"], "second hint\n\nthird hint")
        self.assertEqual(payloads[2]["content"], "Full solution:\n\ncomplete solution")

    def test_named_challenge_prerequisite_resolves_to_ctfd_id(self):
        challenge = {}
        seed_challenges.apply_challenge_prerequisites(
            challenge,
            {"prerequisites": ["03 - AWS Least Privilege and Backup Protection"]},
            {"03 - AWS Least Privilege and Backup Protection": 3},
        )
        self.assertEqual(challenge["requirements"], {"prerequisites": [3]})

    def test_missing_challenge_prerequisite_is_rejected(self):
        with self.assertRaises(ValueError):
            seed_challenges.apply_challenge_prerequisites(
                {},
                {"prerequisites": ["missing challenge"]},
                {},
            )

    def test_requires_two_hints_and_solution(self):
        with self.assertRaises(ValueError):
            seed_challenges.create_ordered_hints(
                "https://ctf.example", "token", 42, ["only one"], "solution"
            )
        with self.assertRaises(ValueError):
            seed_challenges.create_ordered_hints(
                "https://ctf.example", "token", 42, ["one", "two"], ""
            )


if __name__ == "__main__":
    unittest.main()
