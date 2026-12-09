# Cloudx-CTF

**Disposable AWS cybersecurity training labs with guided challenges and rule-based assessment.**

[**Live website**](https://ctf.hmax.space) · [**Challenges**](https://ctf.hmax.space/challenges) · [**Getting Started (illustrated GitHub guide)**](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md) · [Getting Started (website)](https://ctf.hmax.space/getting-started)

![Cloudx-CTF AWS architecture](ric-disposable-cyberlab/docs/cloudx-architecture.svg)

## Getting started

1. Open the [Cloudx-CTF training portal](https://ctf.hmax.space/challenges) to browse challenges and hints.
2. Follow the [step-by-step AWS deployment guide with 11 annotated screenshots](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md).
3. Download [cloudx-demo.yaml](ric-disposable-cyberlab/learner-lab-demo/cloudx-demo.yaml), deploy it in AWS Academy Learner Lab, and connect to your assigned lab.
4. Complete the exercise, run the instructor-operated assessment, and delete the stack after use.

No service needs to run on your personal PC. The portal is hosted on Proxmox; lab infrastructure runs in AWS. The current pilot is instructor-operated, not a self-service multi-tenant range.

## Current features

| Challenge | Assessment | Status |
| --- | --- | --- |
| Linux Security — Exposed Backup | Automated Linux state checks and reflection length | Live AWS tested |
| AWS Lab Security Review | Instructor-reviewed configuration audit | Guided exercise |
| AWS Least Privilege and Backup Protection | Read-only AWS API grader | Optional module; live testing pending |

The hosted CTFd pilot has three challenge listings, free progressive hints, manual instructor-issued completion codes and illustrated onboarding. Persistence across restarts was reported by the deployment operator. Automated website-to-AWS launch, grading, secure score submission and full stack cleanup remain development goals.

## Demonstration

[Watch the 43-second EC2 assessment demonstration (MP4)](ric-disposable-cyberlab/docs/media/cloudx-permissions-demo.mp4).

The recording intentionally shows **85/100**: three technical checks pass, but the minimum 40-character reflection requirement is not satisfied, so the grader withholds 15 points. A separate live test in AWS Academy Learner Lab on December 8, 2026 (US Eastern) went from **20/100 to 100/100**. The reflection check verifies length, not explanation quality; instructor review is still required.

## Documentation and source code

| Resource | Purpose |
| --- | --- |
| [Getting Started](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md) | Full illustrated deployment and SSH walkthrough |
| [Architecture](ric-disposable-cyberlab/docs/architecture.md) | Current design, security boundaries and planned integration |
| [AWS-native module](ric-disposable-cyberlab/learner-lab-demo/AWS-SECURITY-MODULE.md) | Optional security group and S3 exercise |
| [Instructor demo and grading](ric-disposable-cyberlab/learner-lab-demo/README.md) | Commands, reset, reports and cleanup |
| [Cost analysis](ric-disposable-cyberlab/docs/cost-analysis.md) | Estimated AWS session costs |
| [Documentation index](ric-disposable-cyberlab/docs/README.md) | Requirements, mentor notes, adoption plan and development backlog |
| [Source code map](ric-disposable-cyberlab/README.md) | Where to find templates, graders, frontend and experimental code |

[![Cloudx demo validation](https://github.com/hdog27/Cloudx-CTF/actions/workflows/cloudx-demo-tests.yml/badge.svg)](https://github.com/hdog27/Cloudx-CTF/actions/workflows/cloudx-demo-tests.yml)

## Safety and limitations

Use only instructor-authorized lab resources and fake training data. The template restricts SSH access and schedules EC2 termination, but **you must delete the entire CloudFormation stack separately** and verify cleanup. Do not share privileged SSH keys, AWS credentials or CTFd administrator tokens. Full stack teardown still needs documented verification. The optional AWS module passes automated validation but has not yet been live-tested.

---

A cybersecurity and cloud architecture capstone by Harrison Smith.

[Portfolio](https://hmax.space) · [GitHub profile](https://github.com/hdog27)
