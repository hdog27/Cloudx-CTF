# Cloudx-CTF architecture

## Current architecture

![Cloudx-CTF AWS architecture](cloudx-architecture.svg)

[Open or download the architecture SVG](cloudx-architecture.svg) · [Live training portal](https://ctf.hmax.space) · [Illustrated deployment guide](../learner-lab-demo/GETTING-STARTED.md)

This is the same diagram used on the repository home page. It shows the hosted training portal, shared exercise infrastructure, Pacu installed on the temporary EC2 lab, and the AWS configuration module.

Verified: CloudFormation CREATE_COMPLETE, SSH from Windows, a 20/100 baseline, file mode 0644 → 0600 and 100/100 with reflection, JSON report, EC2 later observed Terminated. This is evidence from an instructor-operated lab, not a business pilot. Complete stack deletion still needs documented verification. Termination is consistent with the timer; exact cause/timing has not been independently checked.

Security: dedicated VPC, public IPv4 restricted SSH, existing instructor key, IMDSv2 required, encrypted root volume; Pacu is installed in an isolated Python virtual environment and uses temporary AWS Academy credentials entered interactively. No EC2 IAM role is created. Pacu's read-only EC2 enumeration is account-scoped to the active Learner Lab session, not restricted to this CloudFormation stack; instructor supervision and an authorized sandbox are required. Do not expose instructor SSH, privileged grading, or real secrets to untrusted learners. One instance is not multi-tenant isolation. The portal has 25 exercises. Learners submit earned flags on CTFd. Website scoring and lab grading remain separate.

## Coach and session data

CloudFormation downloads one version-pinned installer over HTTPS, verifies its SHA-256 digest and installs the local checks and learner shell hook. The scheduled service checks 11 Linux tasks about every 20 seconds. It publishes current flags separately from a bounded record of status changes. Learner previews and knowledge checks write a separate untrusted practice journal. The external AWS grader handles 03.

`cloudx-review` merges these sources for feedback. An optional bookmark carries exercise numbers for planning only. A full history is not stored on the portal. The lab does not send commands, credentials, or reflection text to another service. CTFd keeps its own submitted scores. Treat a shared learner shell as a shared session.

## Future architecture
CTFd provides challenge catalog, teams, hints, persistent progress. An authenticated launch/status API would create isolated per-student environments using least privilege and temporary credentials, track expiration, validate attempt-specific results and submit trusted completion records. A teardown worker would remove entire stacks; a separate persistent store would retain authorized reports. API Gateway, Lambda, EventBridge, Terraform and centralized telemetry are future options, not deployed services.

## Design trade-off
Manual CloudFormation deployment avoids dependencies on restricted classroom IAM operations and proves IaC reproducibility. It sacrifices one-click self-service and complete automated teardown. Start with instructor-controlled pilot use; only offer self-service after secure identity binding, tenant isolation and lifecycle cleanup have been tested.

## Pacu installation

CloudFormation installs Pacu on the temporary Amazon Linux EC2 host in an isolated Python virtual environment. The instance does not receive AWS credentials or an IAM role. The instructor enters temporary AWS Academy credentials interactively in Pacu and runs only the documented read-only EC2 enumeration module. Pacu is not installed on the Proxmox CTFd server or student PCs. See [Pacu guide](../learner-lab-demo/PACU-GUIDE.md).

## AWS configuration module

With `EnableAwsSecurityChallenge=true` (the default), CloudFormation adds a detached training security group in the VPC and an empty private S3 bucket. The actual EC2 instance continues to use its restricted instructor group. An independent, read-only AWS CLI grader checks specific resource state. See [AWS module guide](../learner-lab-demo/AWS-SECURITY-MODULE.md). No public bucket or attached overbroad group is created.
