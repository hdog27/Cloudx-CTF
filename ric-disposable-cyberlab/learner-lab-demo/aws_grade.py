#!/usr/bin/env python3
"""Read-only instructor assessment of the optional AWS module using AWS CLI.
Run only in your assigned Learner Lab account; no credential files or secrets needed.
"""
import argparse
import json
import subprocess
from datetime import datetime, timezone

def aws(region, *args):
    result = subprocess.run(["aws", *args, "--region", region, "--output", "json"],
                            capture_output=True, text=True, check=True, timeout=45)
    return json.loads(result.stdout)

def evaluate(group, interfaces, bucket_block, versioning, encryption, ownership):
    permissions = group.get("IpPermissions", [])
    # Compare actual rule exactly; other IPv4, IPv6, references or extra protocols fail.
    least_privilege = (
        len(permissions) == 1 and permissions[0].get("IpProtocol") == "tcp"
        and permissions[0].get("FromPort") == 22 and permissions[0].get("ToPort") == 22
        and [r.get("CidrIp") for r in permissions[0].get("IpRanges", [])] == ["10.72.1.0/24"]
        and not any(permissions[0].get(k) for k in ("Ipv6Ranges", "PrefixListIds", "UserIdGroupPairs"))
    )
    public_block = all(bucket_block.get(k) is True for k in
                       ("BlockPublicAcls", "IgnorePublicAcls", "BlockPublicPolicy", "RestrictPublicBuckets"))
    encrypted = any(r.get("ApplyServerSideEncryptionByDefault", {}).get("SSEAlgorithm") in ("AES256", "aws:kms", "aws:kms:dsse")
                    for r in encryption.get("Rules", []))
    owner_enforced = any(r.get("ObjectOwnership") == "BucketOwnerEnforced" for r in ownership.get("Rules", []))
    checks = [("Restrict detached training group to approved management subnet", 35, least_privilege),
              ("Keep training group detached from network interfaces", 10, not interfaces),
              ("Enable S3 bucket versioning", 30, versioning.get("Status") == "Enabled"),
              ("Preserve all S3 public-access blocks", 15, public_block),
              ("Preserve encryption and bucket-owner-enforced ownership", 10, encrypted and owner_enforced)]
    rubric = [{"criterion": name, "possible": points, "earned": points if ok else 0, "passed": ok}
              for name, points, ok in checks]
    score = sum(r["earned"] for r in rubric)
    return {"challenge_id": "aws-config-remediation-01", "timestamp_utc": datetime.now(timezone.utc).isoformat(),
            "score": score, "max_score": 100, "complete": score == 100, "rubric": rubric,
            "notes": ["Read-only snapshot of selected resource configuration, not proof of student identity.",
                      "Instructor must independently confirm bucket remains empty and review reasoning."]}

def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--stack", default="cloudx-ctf-demo")
    p.add_argument("--region", default="us-east-1", choices=["us-east-1"])
    a = p.parse_args()
    try:
        s = aws(a.region, "cloudformation", "describe-stacks", "--stack-name", a.stack)["Stacks"][0]
        o = {x["OutputKey"]: x["OutputValue"] for x in s.get("Outputs", [])}
        sg = o["TrainingSecurityGroupId"]
        bucket = o["TrainingBackupBucketName"]
        group = aws(a.region, "ec2", "describe-security-groups", "--group-ids", sg)["SecurityGroups"][0]
        interfaces = aws(a.region, "ec2", "describe-network-interfaces", "--filters", "Name=group-id,Values=" + sg)["NetworkInterfaces"]
        b = lambda action: aws(a.region, "s3api", action, "--bucket", bucket)
        report = evaluate(group, interfaces, b("get-public-access-block")["PublicAccessBlockConfiguration"],
                          b("get-bucket-versioning"), b("get-bucket-encryption")["ServerSideEncryptionConfiguration"],
                          b("get-bucket-ownership-controls")["OwnershipControls"])
        print(json.dumps(report, indent=2))
        if report['complete']:
            print('Completion flag: CLOUDX{red-fox}')
    except (subprocess.SubprocessError, OSError, KeyError, IndexError, ValueError) as exc:
        p.exit(1, "Assessment unavailable. Confirm the optional module is deployed and your approved lab credentials permit the read-only APIs (" + type(exc).__name__ + "). Do not bypass restrictions.\n")
if __name__ == "__main__":
    main()
