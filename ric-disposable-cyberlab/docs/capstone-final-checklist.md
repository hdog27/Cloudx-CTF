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
- [x] Review the follow-up mentor feedback. Add a learner walkthrough, learning paths and a fictional incident handoff.
- [ ] Confirm the mentorship recap with the team and share the verified results with the mentor.
- [ ] Confirm each team member's actual contributions and one defensible design decision.
- [ ] Complete slides and rehearse.

## December 12 release

All 25 live challenge numbers and configured practice flags matched the manifest. The four path links opened their intended starter exercises. The student flow uses local checks, an external AWS grader or knowledge questions. The new session review and planning bookmark have no authority over CTFd points. The instructor still provisions AWS manually.

## Validation evidence

The original Linux lab reached CREATE_COMPLETE, accepted SSH and produced 20/100 before repair and 100/100 after. The 43-second recording shows a separate 85/100 partial result. The original instance was seen terminated. Verify the new release using the [live run sheet](../learner-lab-demo/VALIDATION.md).

- [x] Verify 25 hosted entries and compare configured static flags.
- [x] Check the updated template and learner commands offline and in CI.
- [ ] Capture budget, stack timing, the new preflight and an actual AWS learner session.
- [ ] Record a failed check, correction, flag release and CTFd score delta with a fresh approved participant. Redact private details.
- [ ] Verify real timer expiry and complete stack removal. Record observed usage separately from estimates.
- [ ] Document outreach to a primary organization and two additional organizations in the same sector. Distinguish interest from demo review, validation or adoption.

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
- Trade-off: instructor-led provisioning and supervised assessment fit the limited classroom environment and avoid additional services, but require operator time. Automated launch, secure score binding and complete teardown remain future work.

## Five-slide presentation

1. **Problem and value** · Name the affected instructor and student, their need and one measured outcome. Label unconfirmed assumptions.
2. **Executive recommendation** · Request a supervised pilot. Defend the separate portal, temporary AWS lab and cost trade-off.
3. **Architecture and validation** · Show the actual diagram, access boundary, encryption, limitations, cost model and what was tested.
4. **Working demo and adoption** · Show one complete workflow or focused test evidence. Include a proposed owner, adoption step and outcome.
5. **Mentorship and learning** · Explain how feedback changed grading and guidance. Each presenter explains one actual contribution and one defensible decision.

Supporting documents: [customer adoption plan](customer-adoption-plan.md), [mentor impact recap](meeting-notes.md), [cost analysis](cost-analysis.md). Future product work: [integration backlog](integration-backlog.md).
