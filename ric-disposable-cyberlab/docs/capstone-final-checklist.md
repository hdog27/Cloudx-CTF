# Capstone completion pack — December 17, 2026

## Scope and evidence
- Verified in AWS Academy Learner Lab: CloudFormation deployment, Windows SSH, a 20/100 baseline, remediation (0644 → 0600), a 100/100 machine-state report, and EC2 observed in Terminated state.
- The authorized edited recording is linked in the repository README. It intentionally shows 85/100: all technical checks pass, but the 40-character reflection requirement is not met. The separate 100/100 run remains valid evidence.
- The deployment operator reports three live CTFd challenges with hints, manual completion codes, an illustrated guide with 11 images, incorrect-code feedback, and persistence after restart on Proxmox. This is not automated AWS integration.
- Next evidence: live-test the optional AWS module, record actual stack deletion and confirm EBS/network/S3 cleanup; measure deployment duration; demonstrate CTFd entries and supervised grading.
- Do not claim live customer pilot, integrated CTFd grades, automatic entire-stack destruction, AI grading, ScoutSuite or Pacu support, or production multi-student isolation.

## Final presentation outline
1. Problem and customer: cybersecurity instructors need repeatable lab environments with less setup, reset and cleanup work. RIC and CCRI expressed preliminary interest; URI response pending (confirm status). Explain why educational training benefits.
2. Requirements and success criteria: repeatable IaC, restricted access, repeatable assessment, budget and cleanup. Distinguish targets from actual results.
3. As-built AWS architecture diagram (see architecture.md); explain CloudFormation, VPC, security group, EC2, encrypted EBS and local assessment.
4. Demonstration: launch → SSH → baseline → remediate → grade → cleanup. Show 20/100 to 100/100; this measures task remediation, not instructor time savings. Record deployment duration and compare against a measured manual setup if possible.
5. Security, reliability and scalability: instructor-only SSH, IMDSv2, encryption, reset, automatic EC2 termination and manual stack deletion. Discuss limits and next steps.
6. Cost and budget: use cost-analysis.md; distinguish estimated AWS rates from actual Learner Lab consumption.
7. Mentorship: Wayne Schmidt recommended one reproducible challenge, least privilege, learning/feedback loop and cleanup. Show which decisions are visible in the prototype and which remain future work.
8. Customer adoption: one-page handover below; request stakeholder demo review and definition of success. No claim of deployment at RIC or CCRI.
9. Contributions: each team member states their actual contribution and one architecture decision. Confirm Jordan's own work; do not assign invented contributions.

## Rubric mapped to deliverables
Business problem and requirements 20%; architecture/design/validation 20%; security/reliability/scalability 10%; innovation 10%; cost 10%; final presentation 30%. Source: CIS 350 Capstone Mentorship, slide 4. Week 12 slide 6 requires reusable templates, working Learner Lab demo and budget analysis. Optional public presentation December 11; regular final December 17.

## One-page adoption plan (draft for stakeholder review)
**Proposed owner:** Cybersecurity instructor or cyber-range administrator; ownership not confirmed.
**First pilot:** A supervised session with one instructor and a small group using one disposable EC2 lab. Start with Linux permissions, then a guided AWS configuration review. Use fake training data only.
**Cost:** approximately $0.05 per three-hour instance session for the modeled AWS resources, before excluded charges; confirm pricing and actual usage. Self-hosted CTFd costs and instructor time are separate.
**Outside Learner Lab:** provision in an approved AWS account, establish instructor roles and scoped student access, account budget alerts, per-student isolation, reliable full-stack deletion, persistent authenticated assessment records and privacy review. Do not provide the current privileged instructor login to untrusted students.
**Success measures:** launch time, successful rubric completion, reproducible reset, verified teardown, instructor setup effort compared with manual baseline. Agree targets and sample size with stakeholder.
**First action:** present the verified demo to the proposed owner, collect feedback and obtain approval for a small pilot. No live adoption is claimed.

## Before final
- [ ] Confirm CloudFormation DELETE_COMPLETE and no remaining project resources.
- [ ] Capture deployment duration, resource list and budget evidence.
- [x] Install CTFd guided challenges and illustrated onboarding; persistence reported by deployment operator.
- [ ] Live-test AWS-native module and grading; verify full cleanup.
- [ ] Add hosted solutions and a secure server-side assessment path if feasible; do not require the student's PC to host services.
- [ ] Request second mentor meeting and document actual feedback.
- [ ] Ask a named customer contact to review the demo and agree on a useful measure.
- [ ] Confirm each team member's contributions.
- [ ] Prepare final slides and rehearsal; use the approved edited repository clip as evidence of partial-credit grading. Review sensitive identifiers before any additional publication.
