# Cloudx-CTF

An AWS cyber-range prototype for temporary cybersecurity training labs.

I am building Cloudx-CTF to make hands-on labs easier to launch, assess, and clean up. The first exercise focuses on Linux file permissions: give a learner an intentionally overexposed backup file, check the actual machine state after the repair, and produce a structured assessment report.

**Status: working single-host AWS prototype; full CTFd integration remains under development.** The repository contains a CloudFormation demo, a Python grader, validation tests, and architecture/planning documents. On December 8, 2026 (US Eastern time), the demo was launched successfully in AWS Academy Learner Lab: SSH connected, an initial insecure file permissions assessment scored **20/100**, and after remediation the grader scored **100/100**. This is a manual instructor-operated validation, not a multi-student platform test. Full CloudFormation stack teardown and expiration behavior still require validation.

## Architecture overview

![Cloudx-CTF AWS architecture](ric-disposable-cyberlab/docs/cloudx-architecture.svg)

## Recorded Linux permissions demonstration

[Watch the 43-second AWS EC2 terminal demonstration](ric-disposable-cyberlab/docs/media/cloudx-permissions-demo.mp4) (MP4). This clip shows the permissions remediation and automated assessment. The recorded attempt scores **85/100** because the reflection check did not pass; the earlier separate live test achieved **100/100**. GitHub may open the video as a file rather than play it inline.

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
| Live deployment evidence | CloudFormation `CREATE_COMPLETE`, SSH and 20/100 → 100/100 grader confirmed in AWS Academy Learner Lab; expiration and stack teardown remain to be validated |
| Multi-student platform | Future work; the current demo is instructor controlled |
| Central launch API, CTFd integration, and full lifecycle automation | Broader platform direction, not completed demo features |

The next milestone is finishing the documented AWS run with verified stack deletion and an instructor demonstration video. The CTFd Challenges page is not yet populated or integrated with the lab; student launch, hints, authenticated grading, and flag submission remain future work. Afterward, focus on reliable lifecycle management and a repeatable student workflow.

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

- [CTFd challenge setup and local guided lab console](ric-disposable-cyberlab/frontend/ctfd/GUIDED-PILOT.md) — new code; live installation/test pending.
- [As-built and target AWS architecture](ric-disposable-cyberlab/docs/architecture.md)
- [AWS cost estimate and budget controls](ric-disposable-cyberlab/docs/cost-analysis.md)
- [Final capstone checklist and adoption plan](ric-disposable-cyberlab/docs/capstone-final-checklist.md)

## Optional AWS configuration remediation (v0.2)

Enable `EnableAwsSecurityChallenge=true` at stack creation to provision a detached training security group and an empty private S3 bucket. The AWS-native exercise and read-only API grader are new and await live validation. The default remains the previously tested Linux demo. [AWS module guide](ric-disposable-cyberlab/learner-lab-demo/AWS-SECURITY-MODULE.md).
