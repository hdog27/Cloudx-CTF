# Cloudx Coach

Open [Challenges](https://ctf.hmax.space/challenges) and ask your instructor for the assigned learner shell. Confirm `whoami` prints `learner`. Coach is free. Paid hints on CTFd use scoreboard points.

## Learn the loop with 04

1. Open **04 · Private Workspace**. Run `cloudx-start 04` if you need the first step. You can also start directly with `mkdir -p ~/cloudx-practice-04` while automatic selection is on.
2. Create `notes.txt` with fake training text inside that directory. Inspect the directory and file separately. Why does one need a traversal permission?
3. Run `cloudx-try 04` before correcting the permissions. This asks for an immediate preview. Use `cloudx-why 04` to review the security objective.
4. Correct the modes using the mission. Retry the preview. The scheduled grader normally checks about every 20 seconds. Allow another cycle after changes.
5. Run `cloudx-progress 04`. Submit the earned flag on 04 in CTFd. Confirm the score there.
6. Run `cloudx-review` and copy the optional bookmark before the lab expires. Tell the instructor when done. Use `cloudx-start auto` to release a manual selection.

## Controls

| Command | Effect |
| --- | --- |
| `cloudx-help` | Show the in-terminal reference and first exercise. |
| `cloudx-path` or `cloudx-path incident` | Browse all tracks or one track. Also accepts `linux`, `operations` and `security`. |
| `cloudx-start 21` | Pin challenge 21, even if you change directories. |
| `cloudx-start auto` | Restore detection from known commands and practice paths. |
| `cloudx-coach` or `cloudx-coach 07` | Ask again, without pinning the challenge. |
| `cloudx-why 21` | Review the concept and where to begin. |
| `cloudx-mode beginner` | Show more explanation, including on common failed commands. |
| `cloudx-mode intermediate` | Keep automatic guidance concise. |
| `cloudx-mode advanced` | Silence automatic prompts. Explicit commands still work. |
| `cloudx-mode adaptive` | Default. Use earlier preview or quiz results and practice markers to adjust detail. |
| `cloudx-case` | Walk through a fictional backup incident. Separate exposure, evidence gaps and follow-up in three decisions. The drill carries no points. |
| `cloudx-try 21` | Check visible local work now. Only scheduled results release Linux flags. |
| `cloudx-progress` or `cloudx-progress 21` | Show the last Linux assessment or filter to one exercise. |
| `cloudx-review` | Review observed changes, explicit checks, suggested practice and a portable bookmark. |
| `cloudx-review --json` | Print a flag-free JSON summary. Copy it to approved storage before expiration if needed. |
| `cloudx-resume CODE` | Import the bookmark printed by the previous review. It only marks prior practice. |

## Completion

| Exercises | What to submit |
| --- | --- |
| 01, 04–08, 21–25 | Use the flag from `cloudx-progress`. The grader checks the final lab state. |
| 02 and 09–20 | Use the flag from `cloudx-check NN` in the learner shell. The question checks knowledge. Share written evidence with the instructor as assigned. |
| 03 | Work with the instructor in the [AWS module](AWS-SECURITY-MODULE.md). Submit the successful read-only grader's flag. |

CTFd is the only scoreboard. Flags are static practice codes. The marker inside 01's backup is a discovery clue. A student still has to remediate access and write a reflection to earn the completion flag. Length is checked automatically. A human reviews the reasoning. The checks for 05 and 06 cannot reconstruct the complete editing sequence. An access check on 08 also needs the observer account. Use your assigned lab only. Never enter instructor credentials in a learner shell.

## How Coach responds

Recognized Bash actions on practice paths and fixture paths can switch context. A failed grep may indicate no matches. A checksum mismatch can be intentional. Coach uses the exit status to suggest an investigation and cannot diagnose every shell error or see the browser. The hook preserves any existing DEBUG trap and retains only a tool label and selected number between command and prompt. Practice directories still work when another tool owns DEBUG. Ordinary shell history is separate.

## What survives

- The supervised lab tracks one learner environment. A shared shell shares practice data. Use a fresh stack between learners. `cloudx-reset` only resets exercise 01, leaving the session review intact.
- The local journal holds up to 256 explicit previews, quiz responses as pass/fail, and case outcomes. Scheduled observations store up to 256 changes, including the initial 01 score. Repeated timer polls do not count as attempts. No raw commands, answers, file contents, account details or flags enter this report.
- A bookmark encodes previously passed Linux and quiz IDs. Its checksum catches typing mistakes. It is editable and cannot restore grades, evidence, flags or CTFd submissions. The 03 grader is external. There is no identity-linked history service.
- The instance loses its files at termination. Submitted CTFd solves persist separately. No AI API, extra AWS service or software on a student's PC is required.
