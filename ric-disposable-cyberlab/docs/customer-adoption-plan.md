# Cloudx-CTF — customer adoption plan

**Proposed primary customer:** RIC cybersecurity education program  
**Status:** One-page handover proposal for customer review; no institutional adoption commitment.

## Ownership and use

A designated cybersecurity instructor or cyber-range administrator would own the challenge content, approve participant access and operate lab sessions. The institution's AWS administrator would own cloud account permissions and spending limits. The actual owner must be confirmed by the customer.

Start with one supervised instructor-operated Linux permissions exercise. The instructor deploys an approved CloudFormation stack, guides the learner through CTFd, reviews the rubric and reflection, confirms the learner submitted the earned flag on CTFd, and deletes the stack. Expand to the AWS-native exercise only after live validation. Do not give students the instructor's privileged credentials.

## Cost and budget

Estimated AWS infrastructure cost: about **$0.049 per three-hour Linux session** (EC2, 8 GiB gp3 EBS and public IPv4, using the rates in [cost analysis](cost-analysis.md)). Twenty separate sessions are modeled at about $0.98. This excludes additional AWS usage, CTFd hosting, labor, support and taxes. Actual institutional billing may differ. The optional empty S3 module may add request charges and is excluded from this baseline.

Use a customer-approved account and budget alerts, cap runtime, avoid unnecessary services, and verify full stack deletion. Budget alerts are not hard spending caps.

## Changes required outside Learner Lab

Use an approved AWS account with MFA, appropriate non-root roles, scoped credentials, billing controls and verified regional/instance compatibility. Test the reusable template in that account before relying on it. Establish approved lab access, per-student isolation before unsupervised use, safe credential storage, authorized grading, report retention, recovery and full cleanup procedures. These are prerequisites for wider deployment, not implemented features.

## Success criteria and first action

Ask a named customer contact to review the working demonstration and agree on one measurable result. Proposed pilot measures: active setup minutes compared with manual setup, successful deployment/reset rate, assessment correctness and complete teardown. Agree on targets with the customer; no institutional savings or production rollout are claimed.

**First action:** obtain customer approval for a supervised demo/pilot, confirm the owner and learning objective, then perform one documented test with the agreed measure. Review the outcome before expanding to more learners.

[Illustrated setup](../learner-lab-demo/GETTING-STARTED.md) · [Architecture](architecture.md) · [Requirements](customer-requirements.md)
