from pathlib import Path
import unittest


ROOT = Path(__file__).resolve().parents[1]


class CloudFormationTemplateContractTests(unittest.TestCase):
    def test_full_challenge_resources_are_enabled_by_default(self):
        template = (ROOT / "cloudx-demo.yaml").read_text(encoding="utf-8")
        parameter = template.split("  EnableAwsSecurityChallenge:", 1)[1].split("  ExistingKeyPair:", 1)[0]
        self.assertIn("Default: 'true'", parameter)
        self.assertIn("  TrainingSecurityGroup:\n    Type: AWS::EC2::SecurityGroup", template)
        self.assertIn("  TrainingBackupBucket:\n    Type: AWS::S3::Bucket", template)

    def test_only_challenge_seven_log_is_preseeded(self):
        template = (ROOT / "cloudx-demo.yaml").read_text(encoding="utf-8")
        self.assertIn("/home/learner/cloudx-practice-07/auth.log", template)
        self.assertNotIn("/home/learner/cloudx-practice-04", template)
        self.assertNotIn("/home/learner/cloudx-practice-05", template)
        self.assertNotIn("/home/learner/cloudx-practice-06", template)
        self.assertNotIn("/home/learner/cloudx-practice-08", template)

    def test_pacu_is_installed_on_the_temporary_ec2_host(self):
        template = (ROOT / "cloudx-demo.yaml").read_text(encoding="utf-8")
        self.assertIn("python3 -m venv /opt/cloudx-pacu/venv", template)
        self.assertIn("pip install --no-cache-dir --upgrade pacu", template)
        self.assertIn("ln -sfn /opt/cloudx-pacu/venv/bin/pacu /usr/local/bin/pacu", template)
        self.assertIn("PacuStatus:", template)
        self.assertIn("cloudx-pacu-status", template)
        self.assertNotIn("AWS::IAM::InstanceProfile", template)

    def test_pacu_guide_limits_the_exercise_to_read_only_ec2_enumeration(self):
        guide = (ROOT / "PACU-GUIDE.md").read_text(encoding="utf-8")
        self.assertIn("ec2__enum", guide)
        self.assertIn("not automatically restricted to the Cloudx-CTF CloudFormation stack", guide)
        self.assertIn("Do not run privilege-escalation", guide)

    def test_pacu_challenge_is_hands_on_and_scoped(self):
        import json
        catalog = ROOT.parent / "frontend" / "ctfd" / "expanded-challenges.json"
        challenges = json.loads(catalog.read_text(encoding="utf-8"))
        pacu = next(item for item in challenges if item["name"] == "19 - Pacu EC2 Reconnaissance")
        self.assertIn("ec2__enum", pacu["description"])
        self.assertIn("temporary AWS Academy", pacu["description"])
        self.assertIn("do not run privilege-escalation", pacu["description"])
        non_pacu = next(item for item in challenges if item["name"].startswith("18 -"))
        self.assertNotIn("ScoutSuite", non_pacu["description"])

    def test_no_instructions_depend_on_the_catalog_text_file(self):
        template = (ROOT / "cloudx-demo.yaml").read_text(encoding="utf-8")
        self.assertNotIn("catalog.txt", template)
        self.assertNotIn("  Catalog:", template)


if __name__ == "__main__":
    unittest.main()
