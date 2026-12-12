# Cloudx-CTF

**Disposable AWS cybersecurity training labs with guided challenges and rule-based assessment.**

[**Live website**](https://ctf.hmax.space) · [**Challenges**](https://ctf.hmax.space/challenges) · [**Getting Started (illustrated GitHub guide)**](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md) · [Pacu guide](ric-disposable-cyberlab/learner-lab-demo/PACU-GUIDE.md) · [Getting Started (website)](https://ctf.hmax.space/getting-started)

![Cloudx-CTF AWS architecture](ric-disposable-cyberlab/docs/cloudx-architecture.svg)

## Getting started

- **Students:** [Student quick start](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md#student-quick-start) — use the challenge portal and your assigned lab.
- **Instructors:** [Step 0 — AWS access and illustrated deployment](ric-disposable-cyberlab/learner-lab-demo/GETTING-STARTED.md#0-obtain-aws-access) — provision an authorized lab, assess work and clean up.
- **Template:** [cloudx-demo.yaml](ric-disposable-cyberlab/learner-lab-demo/cloudx-demo.yaml).

No service needs to run on your personal PC. The portal is hosted on Proxmox; lab infrastructure runs in AWS. The current pilot is instructor-operated, not a self-service multi-tenant range.

## Start a practice session

**25 guided challenges · 4 learning paths · 1 instructor-operated lab**

| Path | Suggested order |
| --- | --- |
| Linux fundamentals | 04 → 01 → 08 → 21 → 22 → 05 → 06 |
| Cloud operations | 02 → 09 → 10 → 11 → 13 → 12 |
| Cloud security review | 17 → 14 → 15 → 03 → 16 → 19 |
| Incident response | 07 → 23 → 24 → 25 → 18 → 20 |

Open **04 · Private Workspace** in the [portal](https://ctf.hmax.space/challenges). Use `cloudx-start 04` in your assigned learner shell, try a fix, and run `cloudx-try 04`. Ask `cloudx-why 04` for the reasoning. Check `cloudx-progress 04` after the next scheduled assessment and submit the earned flag on CTFd. Use `cloudx-start auto` to unpin the challenge.

- **11 Linux checks** inspect real files or access. The independent AWS configuration grader handles 03. **13 knowledge checks** verify responses to questions. The portal is the scoreboard.
- **Cloudx Coach** responds to recognized paths and selected command outcomes. Choose beginner, intermediate, advanced or adaptive guidance. `cloudx-case` runs an unscored fictional incident handoff.
- **Review** · `cloudx-review` summarizes local checks and observed changes. A portable practice bookmark helps plan the next session. It cannot restore grades. No AI service or additional AWS resource is required for Coach.

[Student command guide](ric-disposable-cyberlab/learner-lab-demo/COACH-GUIDE.md) · [Instructor readiness and evidence checklist](ric-disposable-cyberlab/learner-lab-demo/VALIDATION.md) · [Live lab commands](https://ctf.hmax.space/lab-commands)

All 25 exercises were visible on the hosted site on December 12, 2026. The portal uses a fictional debrief for 19. The repository contains separate instructor materials. The expanded release still needs an end-to-end AWS run.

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
