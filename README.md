# Cloudx-CTF

An AWS cyber-range prototype for temporary cybersecurity training labs.

I am building Cloudx-CTF to make hands-on labs easier to launch, assess, and clean up. The first exercise focuses on Linux file permissions: give a learner an intentionally overexposed backup file, check the actual machine state after the repair, and produce a structured assessment report.

**Status: prototype under development.** The repository contains a CloudFormation demo, a Python grader, validation tests, and architecture/planning documents. Live AWS deployment and end-to-end validation remain to be completed.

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
| Live deployment evidence | Still to capture and verify |
| Multi-student platform | Future work; the current demo is instructor controlled |
| Central launch API, CTFd integration, and full lifecycle automation | Broader platform direction, not completed demo features |

The next milestone is one documented AWS run: successful deployment, before/after grading evidence, the generated report, and verified stack deletion. After that, the focus is reliable lifecycle management and a repeatable student workflow.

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
