# AWS-native remediation module

The template enables this module by default. Keep `EnableAwsSecurityChallenge=true` when launching a fresh stack to support challenges 03 and 14–16. Set it to `false` only if your account cannot create the training resources; those four challenges will then be unavailable. This adds an intentionally overbroad *private* inbound rule to a detached training security group, plus an empty, encrypted, private S3 bucket with versioning initially disabled. It does not expose a workload, create an IAM role, or change the instructor SSH security group. Never attach the training group to an instance or put data in the training bucket.

## Challenge
1. Identify the two training resources in stack Outputs.
2. Narrow the training security group's inbound SSH range from the VPC range to the designated fictional management subnet 10.72.1.0/24. Do not touch the instructor security group.
3. Enable versioning on the empty training bucket in S3 Properties. Keep encryption, bucket-owner-enforced ownership, and all four public-access blocks enabled. Keep the bucket empty.
4. Explain the changes and their security or recovery benefit to the instructor.

## Grade
Use the AWS Academy browser terminal (with active authorized CLI credentials). From a local copy of this repository inside that terminal, run:
```bash
python3 ric-disposable-cyberlab/learner-lab-demo/aws_grade.py --stack cloudx-ctf-demo
```
The grader reads CloudFormation outputs and the specific resource configurations using AWS APIs. Expected baseline 35/100; expected remediated score 100/100. These are expected rubric scores. Instructor must also verify the bucket remains empty and review the explanation. If an API is restricted, report the exact failure; do not bypass restrictions. CTFd completion codes remain manually issued.

## Cleanup and budget
Delete the entire CloudFormation stack after assessment. An empty S3 bucket and unattached security group can be deleted by CloudFormation; do not put objects or versions in the bucket. The EC2 termination timer does not remove these resources. The empty bucket and detached group have no modeled recurring capacity charge; S3 API requests and any unintended storage can incur charges. Never apply changes to real workloads. Changes made in the exercise intentionally differ from the template baseline, so redeploy a fresh stack to reset the exercise.
