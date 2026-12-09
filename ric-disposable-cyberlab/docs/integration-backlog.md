# Cloudx-CTF — hosted integration backlog

Updated December 9, 2026. Final capstone presentation: December 17. Deployment status of CTFd is based on the operator's reported browser-agent results; AWS v0.1 evidence comes from the actual demonstration. GitHub Actions passed for the optional v0.2 code, not a live AWS test.

## Already working
- Proxmox-hosted CTFd: three challenges, three free hints each, instructor-issued static completion codes, 11-image guide, incorrect-code feedback and persistence after restart (operator reported).
- AWS v0.1: CloudFormation deployment, SSH, actual Linux state grading, JSON results, 20/100 baseline and 100/100 repaired state. The edited video intentionally shows 85/100 because the 40-character reflection check fails.
- Optional AWS-native module and graders exist in GitHub; lint and unit tests passed. Live deployment remains unverified.

## Priority 1 — complete the capstone evidence
- [ ] Deploy v0.2 with EnableAwsSecurityChallenge=true in the approved Learner Lab; verify resources, baseline and repaired score. Keep the detached practice group detached and the private bucket empty.
- [ ] Verify full stack deletion after testing, including optional S3 and networking resources. Capture redacted proof and deployment duration.
- [ ] Confirm actual budget consumption and document it separately from estimates.
- [ ] Request mentor and customer demo review; record actual responses, measurable success criteria and contributions.

## Priority 2 — hosted guided experience
- [x] Separate student quick start from instructor deployment in GitHub, including Step 0 for AWS Academy and personal AWS account access (personal-account deployment untested).
- [ ] Mirror the role-specific onboarding in the live CTFd Getting Started page; keep the existing 11 annotated screenshots and links.
- [ ] Add instructor-approved, collapsible or post-completion solutions to the existing CTFd challenge pages. Test access and persistence. Avoid exposing completion codes.
- [ ] Add the updated architecture diagram to the existing site and link to the deployment guide.
- [ ] Present the manual instructor workflow clearly, including how learners request a lab and submit approved completion. No local PC-hosted service is required.
- [ ] Revoke the previously exposed admin token and verify backup/recovery procedures.

## Priority 3 — secure integration (not yet implemented)

First implement a supervised instructor assessment workflow: authenticated instructor assigns an existing lab to a student/team and challenge, requests grading through a protected server-side worker, reviews the rubric and approves completion. Test with a non-admin learner account, reject cross-team access and replayed results, and confirm persistence. Only then expand to student-triggered grading, automated provisioning and cleanup. AWS Academy credentials and policies may preclude a persistent external grader; do not bypass institutional restrictions. Use a dedicated approved AWS account for persistent automation if necessary.

- [ ] A server-side session registry associates authenticated CTFd learner/team, challenge, assigned lab, expiry and attempt ID.
- [ ] A protected instructor-only grading job uses approved, narrowly scoped credentials and a trusted lab identity; it does not accept arbitrary SSH hosts or commands from users.
- [ ] Validate assessment results on the server, retain an audit record, and award CTFd completion only after trusted rubric success and any required instructor review. Static shared codes remain manual pilot only.
- [ ] Implement per-learner isolation and authorization, automated provisioning and full-stack teardown with retries and budget controls. Validate outside Learner Lab if classroom restrictions prevent secure delegation.
- [ ] Add AWS-focused modules and narrowly scoped audit-tool exercises after the core workflow is proven.

## Definition of done for hosted grading
An authenticated participant can open an assigned exercise and view hints; the instructor or authorized worker grades only that participant's lab; an incomplete result does not award full completion; a trusted passing result persists in CTFd; expiry removes resources without losing authorized progress. The participant's personal PC is only a client. Never expose instructor SSH keys, AWS credentials, or a generic privileged execution endpoint.

The December 17 demo can use the already working supervised path if automated integration is not safely ready. Clearly distinguish verified behavior, operator reports, estimates and planned features.
