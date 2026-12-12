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
