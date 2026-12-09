# Business problem and business value

## Customer and problem

Cybersecurity educators and cyber-range operators need repeatable, hands-on training labs. Manual provisioning, resetting, assessment and cleanup may consume instructor time and leave cloud resources running unnecessarily. Flag-only completion may show that a learner found an answer without demonstrating that a security weakness was actually corrected.

The proposed primary customer is RIC's cybersecurity education program; CCRI is a potential additional customer, and URI was approached. Preliminary interest from RIC and CCRI has been reported by the project team. A confirmed pilot owner, detailed operating requirements and formal adoption commitments are not yet documented.

## Proposed solution

Cloudx-CTF combines a self-hosted CTFd portal with reusable AWS CloudFormation infrastructure and rule-based assessment. In the current instructor-operated pilot, the portal presents guided challenges and hints, AWS hosts a temporary exercise, and an instructor runs the grader to assess machine state. The instance has a configurable termination timer; full stack deletion is still an instructor responsibility.

## Expected business value

| Objective | How to measure it | Current evidence |
| --- | --- | --- |
| Reduce repetitive setup effort | Instructor active minutes and total elapsed time to prepare an equivalent lab, manually versus using CloudFormation | Not measured yet |
| Make training repeatable | Number of successful deployments and resets out of attempted runs | Original Linux deployment and assessment verified; repeated-run log needed |
| Improve assessment quality | Correctly detect failed and passed rubric criteria | Observed 20/100 baseline, 85/100 partial-credit example, and separate 100/100 completed attempt |
| Reduce unnecessary resource spend | Estimated and actual cost per lab, and successful complete teardown | Cost model documented; observed billing and full deletion evidence pending |

The 20/100 to 100/100 result demonstrates remediation assessment, not measured institutional savings or student learning effectiveness. Any time or cost savings beyond the observed prototype must be labeled estimates until measured.

## Business case for a supervised pilot

An existing institution-controlled AWS environment and CTFd platform can support a small instructor-supervised exercise without purchasing an additional application hosting service. A modeled three-hour EC2 session costs approximately $0.049 before excluded charges. Instructor time, hosting, network usage, support and security controls must also be considered.

Illustrative ROI framework: monthly instructor time savings = sessions per month × (manual setup minutes − template-assisted setup minutes) / 60. Multiply by a customer-approved loaded hourly labor rate and subtract incremental infrastructure and support costs. No actual labor savings or ROI are claimed.

See [customer requirements](customer-requirements.md), [cost analysis](cost-analysis.md), and [customer adoption plan](customer-adoption-plan.md).
