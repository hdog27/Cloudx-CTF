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

    def test_no_instructions_depend_on_the_catalog_text_file(self):
        template = (ROOT / "cloudx-demo.yaml").read_text(encoding="utf-8")
        self.assertNotIn("catalog.txt", template)
        self.assertNotIn("  Catalog:", template)


if __name__ == "__main__":
    unittest.main()
