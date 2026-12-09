# Proposed intermediate module: AWS security posture assessment

Status: recommendation only. Not deployed, live-tested, or offered as a functional challenge. No new AWS resources are required by this proposal.

## Why ScoutSuite

[ScoutSuite](https://github.com/nccgroup/ScoutSuite) collects cloud configuration through provider APIs and produces a browsable security report. It could extend the current manual AWS review into evidence-based triage. Its findings are leads for investigation, not proof of exploitability or a replacement for instructor judgment.

## Proposed learner exercise

Intermediate · AWS Security · supervised read-only assessment.

An organization asks the learner to prioritize configuration risks in an explicitly assigned training account. The instructor supplies a sanitized, previously generated report for the initial version. Students identify three findings, explain the affected asset and evidence, distinguish an intentional training setting or false positive from an actionable risk, and propose a proportionate remediation and verification plan. Require attention to public exposure, storage protection and identity permissions only where those services exist in the assigned report.

Suggested rubric: evidence accuracy 30%, risk prioritization 25%, remediation quality 25%, limitations and safe handling 20%. Instructor reviews the report and manually issues CTFd completion approval. No AI grading or public privileged endpoint.

## Later supervised live collection

Before a live exercise, pin and test an official ScoutSuite release, review its current AWS permissions and service coverage, and use a dedicated approved training account with a least-privilege read-only identity and short-lived credentials. Broad read-only policies may reveal sensitive configuration; do not copy a generic policy into production. AWS Academy restrictions may prevent collection, so record denied APIs and label coverage gaps rather than bypassing restrictions. Do not provision an account or IAM identity as part of the current capstone work.

Run collection only under instructor supervision from an approved server or lab shell. The learner platform must not depend on software on the instructor's Windows PC. Keep raw reports private: they may contain identifiers and security-sensitive configuration. Publish only sanitized examples after review. Read-only API requests can incur charges or hit quotas; determine costs and allowed services before any run.

## Release gates

- Test collection and report rendering in the authorized environment; document version, permissions, supported services and denied calls.
- Verify seeded findings and expected evidence with the instructor, including false positives and omitted services.
- Verify no mutations, credential disclosure, production targeting or unapproved resource creation.
- Validate a complete learner attempt, hints, solution, rubric and manual completion flow.
- Confirm report retention, access control and cleanup before marking the exercise functional.

Pacu and advanced offensive modules remain deferred to dedicated, explicitly authorized training environments. They are outside the December 17 capstone scope.

## Primary references

- [Official ScoutSuite repository and usage](https://github.com/nccgroup/ScoutSuite)
- [ScoutSuite AWS permissions guidance](https://github.com/nccgroup/ScoutSuite/wiki/Amazon-Web-Services)
