# Cloudx-CTF

**Disposable AWS cybersecurity training labs with guided challenges and rule-based assessment.**

[**Live website**](https://ctf.hmax.space) · [**Challenges**](https://ctf.hmax.space/challenges) · [**Getting Started (illustrated GitHub guide)**](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md) · [Pacu guide](ric-disposable-cyberlab/learner-lab-demo/PACU-GUIDE.md) · [Getting Started (website)](https://ctf.hmax.space/getting-started)

![Cloudx-CTF AWS architecture](ric-disposable-cyberlab/docs/cloudx-architecture.svg)

## Getting started

- **Students:** [Student quick start](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md#student-quick-start) — use the challenge portal and your assigned lab.
- **Instructors:** [Step 0 — AWS access and illustrated deployment](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md#0-obtain-aws-access) — provision an authorized lab, assess work and clean up.
- **Template:** [cloudx-demo.yaml](ric-disposable-cyberlab/learner-lab-demo/cloudx-demo.yaml).

No service needs to run on your personal PC. The portal is hosted on Proxmox; lab infrastructure runs in AWS. The current pilot is instructor-operated, not a self-service multi-tenant range.

## Current features

| Challenge | Assessment | Status |
| --- | --- | --- |
| Linux Security — Exposed Backup | Automated Linux state checks and reflection length | Live AWS tested |
| AWS Lab Security Review | Instructor-reviewed configuration audit | Guided exercise |
| AWS Least Privilege and Backup Protection | Read-only AWS API grader | AWS configuration assessment |
| Pacu EC2 Reconnaissance | Instructor-supervised read-only EC2 inventory | Installed by CloudFormation on the temporary EC2 host |

The hosted CTFd platform has 20 challenges; the repository now defines 25 across Beginner, Intermediate and Hard, with progressive hints, guided solutions, self-service practice completion and illustrated onboarding. The five additional entries require website synchronization. The deployment operator confirmed the expanded catalog persisted after restart. [Explore the full catalog](ric-disposable-cyberlab/frontend/ctfd/EXPANDED-CATALOG.md). The CloudFormation template prepares the Linux workspaces and supports the AWS configuration exercises via `EnableAwsSecurityChallenge=true`. Automated website-to-AWS launch, grading, secure score submission and full stack cleanup remain development goals.

## Demonstration

[Watch the 43-second EC2 assessment demonstration (MP4)](ric-disposable-cyberlab/docs/media/cloudx-permissions-demo.mp4).

The recording intentionally shows **85/100**: three technical checks pass, but the minimum 40-character reflection requirement is not satisfied, so the grader withholds 15 points. A separate live test in AWS Academy Learner Lab on December 8, 2026 (US Eastern) went from **20/100 to 100/100**. The reflection check verifies length, not explanation quality; instructor review is still required.

## Documentation and source code

| Resource | Purpose |
| --- | --- |
| [Getting Started](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md) | Full illustrated deployment and SSH walkthrough |
| [Architecture](ric-disposable-cyberlab/docs/architecture.md) | Current design, security boundaries and planned integration |
| [AWS-native module](ric-disposable-cyberlab/learner-lab-demo/AWS-SECURITY-MODULE.md) | Security group and S3 exercise (enabled by default) |
| [Pacu guide](ric-disposable-cyberlab/learner-lab-demo/PACU-GUIDE.md) | Pacu installation, credentials, safe read-only EC2 inventory and limitations |
| [Cloudx Coach guide](ric-disposable-cyberlab/learner-lab-demo/COACH-GUIDE.md) | Contextual guidance, challenge completion and flag submission |
| [Instructor demo and grading](ric-disposable-cyberlab/learner-lab-demo/README.md) | Commands, reset, reports and cleanup |
| [Cost analysis](ric-disposable-cyberlab/docs/cost-analysis.md) | Estimated AWS session costs |
| [Documentation index](ric-disposable-cyberlab/docs/README.md) | Requirements, mentor notes, adoption plan and development backlog |
| [Source code map](ric-disposable-cyberlab/README.md) | Where to find templates, graders, frontend and experimental code |

[![Cloudx demo validation](https://github.com/hdog27/Cloudx-CTF/actions/workflows/cloudx-demo-tests.yml/badge.svg)](https://github.com/hdog27/Cloudx-CTF/actions/workflows/cloudx-demo-tests.yml)

## Safety and limitations

Use only instructor-authorized lab resources and fake training data. The template restricts SSH access and schedules EC2 termination, but **you must delete the entire CloudFormation stack separately** and verify cleanup. Do not share privileged SSH keys, AWS credentials or CTFd administrator tokens. See the [capstone evidence checklist](ric-disposable-cyberlab/docs/capstone-final-checklist.md) for validation status.

---

A cybersecurity and cloud architecture capstone by Harrison Smith.

[Portfolio](https://hmax.space) · [GitHub profile](https://github.com/hdog27)
