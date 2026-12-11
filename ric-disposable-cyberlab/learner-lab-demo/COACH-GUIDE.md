# Cloudx Coach and completion

Deploy the YAML once per assigned lab. It downloads the pinned coach installer automatically. No personal-PC installation or AI service is required.

## Student workflow

1. Open a challenge on CTFd and enter the assigned learner shell.
2. Run `cloudx-start 04` (choose 01–25). `cloudx-coach 04` repeats advice.
3. Complete the task and obtain the flag using the method below.
4. Submit the flag on CTFd, the central scoreboard.

| Challenges | Completion |
|---|---|
| 01, 04–08, 21–25 | `cloudx-progress` — automatic local technical checks every minute |
| 03 | AWS grader in the authorized AWS Academy browser terminal |
| 02, 09–20 | `cloudx-check NN` — knowledge check, not verification of live task execution |

The 11 local challenges have state-aware feedback; the remaining challenges have contextual guidance. Local checks verify observable artifacts, not command history or understanding. For 05 and 06 final state does not establish the entire sequence of actions. Challenge 19's actual Pacu activity remains instructor-supervised. No instructor flag issuance is required. Instructor controls deployment and access; do not share privileged shells or credentials. Static flags are public practice answers, not secure exam secrets. Test fresh deployment, positive and negative checks, flag submission, timer and full stack cleanup.
