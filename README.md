# Cloudx-CTF

An AWS cyber-range prototype for temporary cybersecurity training labs.

I am building Cloudx-CTF to make hands-on labs easier to launch, assess, and clean up. The first exercise focuses on Linux file permissions: give a learner an intentionally overexposed backup file, check the actual machine state after the repair, and produce a structured assessment report.

**Status: live guided CTFd pilot and verified single-host AWS prototype; automated website-to-AWS integration remains under development.** The repository contains a CloudFormation demo, a Python grader, validation tests, and architecture/planning documents. On December 8, 2026 (US Eastern time), the demo was launched successfully in AWS Academy Learner Lab: SSH connected, an initial insecure file permissions assessment scored **20/100**, and after remediation the grader scored **100/100**. This is a manual instructor-operated validation, not a multi-student platform test. The instance was subsequently observed terminated; complete stack cleanup and timer causation still require documented verification. The deployment operator reports that three CTFd challenges, free hints and the illustrated setup guide are live on Proxmox and persisted after a restart.

## Architecture overview

![Cloudx-CTF AWS architecture](ric-disposable-cyberlab/docs/cloudx-architecture.svg)

## Recorded Linux permissions demonstration

[Watch the 43-second AWS EC2 terminal demonstration](ric-disposable-cyberlab/docs/media/cloudx-permissions-demo.mp4) (MP4). This clip intentionally demonstrates **partial credit and negative validation**: after correcting the file permissions, the learner does not satisfy the minimum 40-character reflection requirement. The grader awards **85/100** for the three successful technical checks and withholds the 15 reflection points. A separate live test with a qualifying reflection achieved **100/100**. This demonstrates that technical remediation alone is not enough for full credit; the reflection check measures length, not the correctness of the explanation. GitHub may open the video as a file rather than play it inline.

## Start here

| Resource | What it contains |
| --- | --- |
| [Instructor-operated demo](ric-disposable-cyberlab/learner-lab-demo/README.md) | Prerequisites, deployment instructions, the Linux exercise, grading, and cleanup |
| [CloudFormation template](ric-disposable-cyberlab/learner-lab-demo/cloudx-demo.yaml) | Temporary EC2 lab and supporting networking |
| [Python grader](ric-disposable-cyberlab/learner-lab-demo/grader.py) | File-permission and access checks with JSON reporting |
| [Grader tests](ric-disposable-cyberlab/learner-lab-demo/tests/test_grader.py) | Automated tests for the assessment logic |
| [Architecture](ric-disposable-cyberlab/docs/architecture.md) | Broader platform design |
| [Mentor feedback and roadmap](ric-disposable-cyberlab/docs/mentor-feedback-roadmap.md) | Project direction and staged delivery |

## Current demo

The demo is designed for an instructor-operated AWS Academy Learner Lab environment. It uses Amazon Linux 2023 and an existing EC2 key pair.

1. Deploy the CloudFormation template with SSH restricted to the operator's public IP.
2. Inspect a backup file with intentionally insecure permissions.
3. Correct its permissions and write a short reflection.
4. Run the grader to check permissions and read access using separate Linux users.
5. Inspect the JSON assessment report.
6. Delete the CloudFormation stack and verify cleanup.

The template schedules instance termination after a selected runtime. **Instance termination is not complete stack cleanup:** networking resources remain until the stack is deleted.

The grader evaluates defined rules. Its reflection check measures length, not the correctness of the explanation. AI grading and centralized flag submission are not integrated into this demo.

## What exists and what comes next

| Area | Current state |
| --- | --- |
| Single-host Linux exercise | Template and grader are in the repository |
| Automated validation | Grader tests and a CloudFormation lint/test workflow are included |
| Live deployment evidence | CloudFormation `CREATE_COMPLETE`, SSH, 20/100 → 100/100 grading, intentional 85/100 partial-credit recording and observed terminated EC2; full stack teardown remains to be verified |
| Hosted CTFd portal | Three guided challenge listings, three free hints per challenge, manual completion codes and illustrated onboarding; persistence after restart reported by deployment operator |
| Multi-student platform | Future work; the current demo is instructor controlled |
| Central launch API, CTFd integration, and full lifecycle automation | Broader platform direction, not completed demo features |

The next milestone is to live-test the optional AWS-native remediation module, document full stack deletion, and close the gap between the hosted CTFd guided challenges and the AWS assessment workflow. Student-specific authorization, integrated solutions, secure grader invocation, trusted scoring and full lifecycle automation remain future work. See the [prioritized integration backlog](ric-disposable-cyberlab/docs/integration-backlog.md).

## Repository layout

- `ric-disposable-cyberlab/learner-lab-demo/`: the smallest deployable exercise.
- `ric-disposable-cyberlab/docs/`: requirements, architecture, and project notes.
- `ric-disposable-cyberlab/backend/`, `infrastructure/`, and `frontend/`: early platform scaffolding.
- `ric-disposable-cyberlab/ctf/`: challenge material.
- `.github/workflows/cloudx-demo-tests.yml`: demo validation workflow.

See the [demo guide](ric-disposable-cyberlab/learner-lab-demo/README.md) before deploying. It documents the environment restrictions, resource costs, access model, and manual cleanup requirements.

## About

A cybersecurity and cloud class capstone by Harrison Smith, developed through hands-on lab work and mentor feedback.

[Portfolio](https://hmax.space) · [GitHub profile](https://github.com/hdog27)

## Guided training pilot and final capstone

- [CTFd challenge setup and local guided lab console](ric-disposable-cyberlab/frontend/ctfd/GUIDED-PILOT.md) — hosted challenge catalog installed according to deployment operator; private local console remains optional and is not part of the hosted platform.
- [As-built and target AWS architecture](ric-disposable-cyberlab/docs/architecture.md)
- [AWS cost estimate and budget controls](ric-disposable-cyberlab/docs/cost-analysis.md)
- [Final capstone checklist and adoption plan](ric-disposable-cyberlab/docs/capstone-final-checklist.md)

## Optional AWS configuration remediation (v0.2)

Enable `EnableAwsSecurityChallenge=true` at stack creation to provision a detached training security group and an empty private S3 bucket. The AWS-native exercise and read-only API grader are new and await live validation. The default remains the previously tested Linux demo. [AWS module guide](ric-disposable-cyberlab/learner-lab-demo/AWS-SECURITY-MODULE.md).
