# Cloudx Coach and completion

The instructor provisions one disposable lab with cloudx-demo.yaml. The template downloads a version-pinned coach installer during bootstrap. Students use the existing learner shell; no local application or AI subscription is required.

## Student workflow

1. Open a challenge on Cloudx-CTF.
2. Enter the assigned learner shell and type `cloudx-start 04` (replace 04 with the challenge number).
3. Follow the task and coach guidance. `cloudx-coach 04` repeats guidance.
4. Obtain the flag using the route below, then submit it on CTFd.

| Challenges | Completion |
| --- | --- |
| 01, 04, 08 | `cloudx-progress` displays verified local technical results and earned flags, refreshed every minute. |
| 03 | In the authorized AWS Academy browser terminal, run the documented AWS grader. It prints the flag when all configuration checks pass. |
| 02, 05–07, 09–20 | After performing the task, run `cloudx-check NN` in the learner shell. The interactive knowledge check gives feedback and releases a practice flag for a correct answer. It does not verify that the live task was performed. Challenge 19's actual Pacu activity remains instructor-supervised. |

State-aware terminal guidance exists for 01, 04, 05, 06, 08; other challenges provide contextual guidance. Knowledge checks test one concept each and are not substitutes for evidence of complete practical work. No instructor needs to issue a flag. The existing instructor-only deployment, access and reset workflow remains. Do not share AWS credentials or privileged shells with students.

The central scoreboard is CTFd. Lab results are formative feedback, not additional scoreboard points. All 20 static practice flags are public in the repository; they are not suitable as secure exam secrets. The orange-weasel discovery marker is separate from challenge 01's completion flag.

Verify fresh deployment, the timer and learner prompt, correct and incorrect knowledge checks, all three local technical flag releases, the AWS grader, expiration and full stack deletion. The runtime includes bootstrap downloads.
