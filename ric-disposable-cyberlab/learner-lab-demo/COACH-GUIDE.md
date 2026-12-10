# Cloudx Coach and assessment

Challenge 01 has a state-aware coach in the learner Bash shell. Enter using the instructor's existing supervised workflow. The coach checks the backup permissions and reflection file size, displays advice when the state changes, and does not record commands or send data externally.

- `cloudx-coach`: repeat current advice.
- `cloudx-progress`: read the latest automatic assessment, refreshed every five minutes.
- `sudo cloudx-grade`: instructor-only immediate detailed assessment.
- `sudo cloudx-reset`: instructor-only reset.

The automatic score is formative feedback, not CTFd points. The instructor reviews the explanation and issues the website completion code for challenge 01. The backup contains the discovery marker CLOUDX{orange-weasel}; finding it demonstrates discovery, not successful remediation. A separate discovery challenge could accept this marker, but do not replace the remediation completion code with it. Static discovery flags are public in the template and suitable only for practice, not competitive proof. Other challenges retain their current assessment methods.

The coach is rule-based, limited to challenge 01, and does not identify the exact command typed. No AI service or additional AWS resources are required. The expiration timer begins during bootstrap, so package installation counts toward the selected session runtime.

Verify on a fresh deployment: enter learner shell, inspect the backup, change permissions, write a reflection, wait for the next assessment, check cloudx-progress, reset, and verify expiration and full stack deletion.