# Cloudx-CTF release and live run checklist

**December 12, 2026 · Target presentation December 17**

## Evidence before deployment

| Scope | Evidence | Limits |
| --- | --- | --- |
| Original AWS lab | Earlier Learner Lab run reached CREATE_COMPLETE and SSH. Challenge 01 went from 20/100 to 100/100. The earlier [recording](../docs/media/cloudx-permissions-demo.mp4) shows 85/100 in a separate attempt. | Earlier release only. The instance was later seen terminated. Exact cause, time and full stack deletion still need evidence. |
| Current release | [Merged code](https://github.com/hdog27/Cloudx-CTF/pull/5) · [CI on main](https://github.com/hdog27/Cloudx-CTF/actions/runs/49019851160). The template downloads immutable installer `49efc0ae` and checks the full file digest. | Automated tests and template linting cannot exercise AWS initialization. |
| Offline rehearsal | The installer ran in an isolated local filesystem. All 11 Linux exercise fixtures passed. Changing 21 to an incorrect mode withheld its flag. The shell presented contextual prompts, quiz and case feedback, and a flag-free review. | Account checks and service management were simulated. The grader was invoked manually. No claim about AWS identity isolation or scheduling. |
| Hosted portal | 25 visible exercises. Each configured static practice flag matched its numbered manifest entry. Four path links opened the intended starter challenge. | This checked the site configuration. A non-admin solve, hint deductions, starter balance and actual scoreboard change remain unverified. |

## One clean run

Use the [illustrated setup](GETTING-STARTED.md) and the [single YAML](cloudx-demo.yaml). Only the instructor operates AWS, handles keys and retains access to the privileged shell. Avoid showing IPs, account identifiers, tokens, keys, flags, or private reports on recordings.

- [ ] **Before launch** · Check for prior Cloudx stacks. Record time, starting balance and its unit. Use us-east-1, a matching key, current instructor IPv4 /32, t3.micro, and the enabled training module. Select a runtime within the session budget, allowing for bootstrap and cleanup.
- [ ] Record creation start and CREATE_COMPLETE separately. Save redacted Outputs. Connect with the matching key. Run `sudo cloud-init status --wait` followed by `sudo cloudx-status`. Wait for the first grading cycle. Confirm a ready marker, a fresh report and both timers. Record readiness time and the next expiration trigger.
- [ ] If readiness fails, inspect `/var/log/cloudx-bootstrap.log` and `sudo journalctl -u cloudx-auto-grade.service` privately. Do not retry by launching another stack until the first is accounted for.
- [ ] Capture the challenge 01 baseline with `sudo cloudx-grade`. An unmodified working lab should show 20/100. Have the instructor open `sudo su - learner`. Confirm `whoami` returns `learner`.
- [ ] **Record one workflow** · Use a fresh approved participant or team that has not solved 04. Capture initial score and open **04 · Private Workspace**. Start with `mkdir -p ~/cloudx-practice-04`, without a manual selection. Verify Coach switches to 04. Inspect permissions. Create `notes.txt` with fake text. Use a known incorrect mode on this practice file, then `cloudx-try 04`. After a scheduled cycle confirm `cloudx-progress 04` withholds the flag.
- [ ] Correct the directory and file permissions to the mission requirements. Preview and wait for a fresh scheduled check. Capture the pass. Hide the flag in public footage. Submit on CTFd, verify the **actual** score delta, and show `cloudx-review`. With no hints and a first solve, the expected increase for 04 is 100 points. Record differences.
- [ ] **Additional checks** · Try `cloudx-start 21`, `cloudx-why`, `cloudx-mode advanced`, `cloudx-mode adaptive` and `cloudx-start auto`. Confirm an incorrect quiz answer and an unscored `cloudx-case` do not award points. Record a Linux rubric comparison on 01 if time permits. Verify the AWS grader separately only when permitted.
- [ ] Before expiration, save only approved evidence. Record timer status near the deadline and the actual EC2 state transition. If you clean up early, record expiry as untested. The timer targets EC2 only.
- [ ] **Delete your complete Cloudx stack**. Check DELETE_COMPLETE. Verify the instance, volume, address, empty training bucket, security groups, subnet, routes, gateway and VPC are gone. Never remove Academy-managed infrastructure. Record the ending balance and observation time. Billing can lag. An unchanged display cannot establish zero spend.

## How to fill the run sheet

Pick one time zone. The terminal may display UTC, so convert timestamps or record all of them in UTC. Use the following as an example only. Replace every value with your actual observations.

| Section | Where to look | What to write |
| --- | --- | --- |
| 1. Before launch | Learner Lab toolbar or AWS Details, then CloudFormation Parameters | Date, time zone, balance **and unit** with timestamp, instance type and selected runtime. If the account shows usage instead of remaining credit, keep that label. |
| 2. Ready | CloudFormation Events, EC2, then instructor terminal | Record when you clicked Create, when the stack reached CREATE_COMPLETE and when the preflight passed. From `sudo cloudx-status`, copy bootstrap seconds and the next **cloudx-expire.timer** trigger. Count active setup with a stopwatch paused while waiting. Elapsed setup includes the wait. Write a short inventory and save the full resource list privately. |
| 3. Student | Challenge 04 in CTFd, learner terminal and scoreboard | Capture the initial score for a participant or team that has never solved 04. Record the two file states, scheduled results, score after submitting, total hint points and any human interventions. Coach prompts are free. Keep the actual flag out of this log. |
| 4. Cleanup | EC2 state, CloudFormation Events and resource consoles | Record the observed termination time and cause if known. Record stack deletion separately and verify that its resources are gone. If you delete early, mark the timer untested. |
| 5. Cost | EC2 launch and termination timestamps, then the same budget display | Use observed EC2 duration for the [cost model](../docs/cost-analysis.md). Record the ending reading, recheck time, evidence location and one open question. Keep missing or delayed billing marked pending. |

**Fictional example.** You click Create at 10:00, see CREATE_COMPLETE at 10:03 and the first passing preflight at 10:07. Elapsed setup is seven minutes. If you spent four of those minutes waiting, active setup was three. An EC2 instance running from 10:02 to 11:33 has an observed duration of 91 minutes even if the selected timer was 90 minutes. At the project’s reference rates that models about $0.02469 before extras. An unchanged lab balance does not establish a zero charge.

For a private rehearsal on a **fresh** learner workspace, make the practice directory owner-only (700) and use fake notes. Record a check with the file at 644 and another at 600. A preview is immediate. Allow a new scheduled check after **each** state before reading `cloudx-progress 04`. The scoreboard changes only after the participant submits a valid flag. The [feedback page](https://ctf.hmax.space/feedback) accepts suggestions and links to post-solve ratings. For a customer review, ask which outcome would justify a pilot and who would own it.

## Evidence to retain privately

| Item | Record |
| --- | --- |
| Date, timezone, template revision, module and runtime | |
| Start balance and time / end balance and time / later recheck | |
| Stack request / CREATE_COMPLETE / learner-ready time | |
| Active instructor minutes / elapsed minutes | |
| Deliberate failed state / corrected state / grade before and after | |
| Website score before / after / hints used | |
| Expiry scheduled / observed termination / DELETE_COMPLETE / residual checks | |
| Cost model / usage observed / unverified charges | |
| Stakeholder feedback, owner and next decision | |

Compare equivalent setups only. A rubric increase measures task remediation. Measure setup savings separately or leave them as a pilot hypothesis. For the five-slide plan see the [capstone checklist](../docs/capstone-final-checklist.md).
