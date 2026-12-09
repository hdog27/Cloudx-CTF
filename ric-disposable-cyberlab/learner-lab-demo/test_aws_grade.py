import unittest
from aws_grade import evaluate

class AwsGradeTests(unittest.TestCase):
    def test_initial_and_remediated(self):
        group = {"IpPermissions": [{"IpProtocol": "tcp", "FromPort": 22, "ToPort": 22,
                                    "IpRanges": [{"CidrIp": "10.72.0.0/16"}]}]}
        block = dict.fromkeys(("BlockPublicAcls", "IgnorePublicAcls", "BlockPublicPolicy", "RestrictPublicBuckets"), True)
        encryption = {"Rules": [{"ApplyServerSideEncryptionByDefault": {"SSEAlgorithm": "AES256"}}]}
        ownership = {"Rules": [{"ObjectOwnership": "BucketOwnerEnforced"}]}
        self.assertEqual(evaluate(group, [], block, {}, encryption, ownership)["score"], 35)
        group["IpPermissions"][0]["IpRanges"][0]["CidrIp"] = "10.72.1.0/24"
        self.assertEqual(evaluate(group, [], block, {"Status": "Enabled"}, encryption, ownership)["score"], 100)
        self.assertEqual(evaluate(group, [{"NetworkInterfaceId":"eni-example"}], block, {"Status": "Enabled"}, encryption, ownership)["score"], 90)
        group["IpPermissions"][0]["Ipv6Ranges"] = [{"CidrIpv6":"::/0"}]
        self.assertEqual(evaluate(group, [], block, {"Status": "Enabled"}, encryption, ownership)["score"], 65)
if __name__ == "__main__":
    unittest.main()
