# Capstone completion pack — December 17, 2026

## Graded scope

Based on CIS 350 Capstone Mentorship slides 4–7 and Week 12 slide 6. The final is December 17. The optional December 11 public event is not the regular final.

| Evaluation category | Weight | Evidence / deliverable | Readiness |
| --- | ---: | --- | --- |
| Business problem and requirements | 20% | [Business case](business-problem.md), [requirements](customer-requirements.md), [adoption plan](customer-adoption-plan.md) | Written; customer confirmation pending |
| Cloud architecture, technical design and validation | 20% | [Architecture](architecture.md), [template and deployment](../learner-lab-demo/GETTING-STARTED.md), [video](media/cloudx-permissions-demo.mp4) | Original Linux workflow verified; full deletion evidence pending |
| Security, reliability and scalability | 10% | Architecture controls, constraints and design trade-off below | Documented; no multi-user load/isolation claim |
| Innovation and emerging technology | 10% | Guided CTFd catalog, disposable AWS infrastructure, rule-based feedback and retry | Existing prototype evidence; no AI integration needed |
| Cost analysis and optimization | 10% | [Unit cost and budget-preservation analysis](cost-analysis.md) | Estimate documented; observed usage pending |
| Final professional presentation | 30% | Slides, demo, contributions and rehearsal | Pending |

## Required evidence and remaining tasks

- [x] Identify business need and potential stakeholders.
- [x] Demonstrate the original AWS Learner Lab workflow and create reusable CloudFormation template.
- [x] Prepare a single current architecture diagram.
- [x] Document estimated costs, budget preservation and design trade-offs.
- [x] Draft a one-page customer adoption plan and mentor impact recap.
- [ ] Record full stack deletion and verify no project resources remain.
- [ ] Capture actual Learner Lab budget/usage and deployment duration.
- [ ] Compare one meaningful before-and-after measure. Separate lab evidence from estimated business impact.
- [ ] Obtain named customer demo review and agree on a useful outcome; confirm actual owner and update the adoption plan.
- [ ] Meet Wayne again, record real feedback and finalize the mentor impact recap.
- [ ] Confirm each team member's actual contributions and one defensible design decision.
- [ ] Complete slides and rehearse.

The 20-challenge catalog uses the shared lab template, optional AWS resources and offline scenarios. Live validation of the expanded lab is tracked in [VALIDATION.md](../learner-lab-demo/VALIDATION.md). Advanced tools, more challenges, AI, integrated grading, automated self-service and production isolation are not explicit course requirements. Do not make them prerequisites for the final.

## Validation evidence

The original Linux lab reached CREATE_COMPLETE, accepted authorized SSH, and generated a 20/100 baseline and 100/100 repaired assessment. The 43-second video intentionally shows 85/100 when the reflection-length check fails. The instance was later observed Terminated; this is consistent with expiry but does not establish exact timer causation. Full stack deletion still needs evidence. The operator reports all 20 hosted CTFd challenges, hints, guide and restart persistence; automatic website-to-AWS grading is not implemented.

## Measurement procedure for business value

Use one equivalent authorized lab specification and compare manual versus template-assisted setup. Include the same completion condition: EC2 reachable, learner exercise initialized and initial grader runs. Record active operator minutes separately from total wall-clock time. Do not assume that stack CREATE_COMPLETE alone means the lab is ready.

| Measurement | Manual setup | CloudFormation setup |
| --- | --- | --- |
| Active instructor minutes | Not measured | Not measured |
| Total elapsed minutes | Not measured | Not measured |
| Setup steps (define what counts) | Not measured | Not measured |
| Initial grader result | Not measured | 20/100 verified in prior run |
| Full deletion confirmed | Not measured | Pending |

If manual setup cannot safely be repeated within time/budget, use the measured 20/100 to 100/100 rubric change as focused lab validation, explain that it measures task remediation rather than instructor savings, and request agreement on a future setup-effort pilot. No fabricated baseline or ROI.

## Security, reliability and scalability talking points

- Security: dedicated VPC, restricted instructor SSH, IMDSv2, encrypted root storage and fake data. No public privileged grader or student access to instructor credentials.
- Reliability: reusable template, automated lint/tests, reset helper, explicit rubric and report, rollback behavior and manual full-stack cleanup.
- Scalability: the same template can be reused for separate supervised sessions; no concurrent load test or production per-student isolation has been performed.
- Trade-off: manual CloudFormation and instructor-led grading fit the limited classroom environment and avoid additional services, but require operator time. Automated launch, secure score binding and complete teardown remain future work.

## Final presentation outline

1. Business need and stakeholders; distinguish feedback from assumptions.
2. Requirements, proposed business value and measurable outcome.
3. Current architecture and why this design fits the customer.
4. Working demo: deployment, challenge, remediation, grading and cleanup.
5. Security, reliability, scalability and limitations.
6. Cost estimate, actual observations if available and budget preservation.
7. Mentor impact and actual team contributions.
8. One-page adoption plan, customer review, next step.

Supporting documents: [customer adoption plan](customer-adoption-plan.md), [mentor impact recap](meeting-notes.md), [cost analysis](cost-analysis.md). Future product work: [integration backlog](integration-backlog.md).
