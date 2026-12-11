# Cloudx Coach and completion

Deploy the YAML once per assigned lab. It downloads the pinned coach installer automatically. No personal-PC installation or AI service is required.

## Student workflow

1. Open a challenge on CTFd and enter the assigned learner shell.
2. Start the exercise normally. The coach detects known practice paths in common Bash commands and the current working directory. `cloudx-start 04` is an optional manual override; `cloudx-start auto` restores automatic selection. `cloudx-coach 04` repeats advice. For console-based or ambiguous exercises, use the manual override.
3. Complete the task and obtain the flag using the method below.
4. Submit the flag on CTFd, the central scoreboard.

| Challenges | Completion |
|---|---|
| 01, 04–08, 21–25 | `cloudx-progress` — automatic local technical checks every minute |
| 03 | AWS grader in the authorized AWS Academy browser terminal |
| 02, 09–20 | `cloudx-check NN` — knowledge check, not verification of live task execution |

Automatic context detection runs locally in the learner shell, retains only the selected challenge number, and adds no command-history collection or external transmission. It preserves an existing DEBUG trap. Ordinary Bash history remains unchanged. The 11 local challenges have state-aware feedback; the remaining challenges have contextual guidance. Local checks verify observable artifacts, not command history or understanding. For 05 and 06 final state does not establish the entire sequence of actions. Challenge 19's actual Pacu activity remains instructor-supervised. No instructor flag issuance is required. Instructor controls deployment and access; do not share privileged shells or credentials. Static flags are public practice answers, not secure exam secrets. Test fresh deployment, positive and negative checks, flag submission, timer and full stack cleanup.

## When you do not know where to begin

Run `cloudx-start 21` (replace 21 with the challenge number) to get an initial objective and tool suggestion. This is optional: automatic detection is enabled by default. Coach messages use a lightbulb prefix. Run `cloudx-start auto` to resume automatic detection. Coaching is free learning guidance; paid CTFd hints and solutions are separate and progressively more specific. Some existing coach messages overlap with introductory hints; this is a guided practice platform, not a strict examination environment.
