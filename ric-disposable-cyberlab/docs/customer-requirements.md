# Customer requirements and validation

## Stakeholder status

| Organization | Current evidence | Remaining confirmation |
| --- | --- | --- |
| Rhode Island College | Project team reports preliminary interest; potential primary educational customer | Named owner, demo review, learning objective and pilot success measure |
| Community College of Rhode Island | Project team reports preliminary interest | Named contact, demo review and suitability for curriculum |
| University of Rhode Island | Outreach reported; response not confirmed | Confirm outreach outcome; do not imply interest or approval |

These are outreach statuses, not signed requirements or confirmed implementation commitments.

## Proposed requirements and acceptance criteria

| ID | Requirement | Acceptance evidence | Status |
| --- | --- | --- | --- |
| R1 | Repeatable AWS lab setup | CloudFormation reaches CREATE_COMPLETE; operator connects to the lab | Original Linux workflow verified |
| R2 | Guided exercise | Challenge description, objectives and progressive hints available | Hosted CTFd catalog reported live |
| R3 | Meaningful assessment | Grader distinguishes insecure, partially completed and remediated state | Verified Linux 20/100, 85/100 and 100/100 evidence |
| R4 | Controlled access | Instructor SSH restricted to a designated source; no public privileged grader | Design implemented; not a multi-tenant isolation test |
| R5 | Bounded runtime and cleanup | Instance expiry and full stack DELETE_COMPLETE with no leftover project resources | Termination observed; full deletion evidence pending |
| R6 | Predictable session cost | Documented estimate and observed usage where available | Cost estimate available; actual billing evidence pending |
| R7 | Adoption and handover | Named owner, operating plan, agreed success metric and next step | Draft adoption plan; customer confirmation pending |

All proposed requirements remain subject to customer review. These acceptance criteria describe what can be demonstrated, not customer approval.

## Customer demo review questions

1. Is manually preparing and resetting cybersecurity labs a problem in your program? Which step consumes the most time?
2. Would a reusable AWS template with guided exercises and state-based assessment help?
3. Which course, learning objective and supervised pilot size would you choose?
4. What measurable result would make the pilot useful: setup effort, successful resets, assessment accuracy or another measure?
5. Who would own the deployment, AWS account, budget and ongoing support?
6. What security and student access constraints must be addressed before adoption?

## Record the actual response

- Contact and role:
- Organization and date:
- Need confirmed (quote only with permission, otherwise summarize):
- Demo reviewed:
- Agreed measure and target:
- Proposed owner and first step:
- Unresolved requirements:

Do not fill these fields until a real conversation or response occurs. Keep personal correspondence and sensitive contact details out of the public repository unless authorized.
