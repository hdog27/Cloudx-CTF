import unittest
from unittest.mock import patch

import seed_challenges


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
