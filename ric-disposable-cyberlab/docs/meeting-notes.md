# Meeting Notes

## Mentor Meeting — Wayne Schmidt

Date: October 2026 (exact date TBD)

### Decisions / recommendations
- Differentiate from basic flag-only CTFs through measurable learning and feedback.
- Start with **one AWS challenge**; prove provisioning, isolation, and teardown.
- Use the loop: **Attempt → Observe → Assess → Explain → Adapt → Retry**.
- Keep permissions minimal and labs temporary; plan for eventual cloud/on-prem portability.

### Partner ownership
- Harrison: leading current platform work and customer outreach.
- Jordan: responsibilities not yet agreed.

### Customer feedback
- RIC and CCRI contacts expressed preliminary interest; pilot requirements still need validation.
- Ask an instructor to define one learning objective and acceptable success evidence.

### Next actions
- Deploy one repeatable Terraform-managed AWS lab.
- Preserve relevant commands, events, and learner workflow for review and feedback; protect sensitive data.
- Link attempt results to the learner, including outcome and explanation.
- Test access isolation, expiration, and complete resource cleanup.
- Keep telemetry expansion, forensics, and multicloud support on the future roadmap.

More detail: [Mentor feedback roadmap](mentor-feedback-roadmap.md).

## Mentor impact recap — draft for second meeting

| Mentor recommendation | Project decision and evidence | Business implication |
| --- | --- | --- |
| Prove a small reproducible exercise before expanding | Chose CloudFormation for the first verified Learner Lab demo rather than depending on an untested Terraform/API stack | Simpler reproducible instructor setup in the classroom environment |
| Assess learning beyond flags | Python grader checks file mode, actual access as separate users and reflection length; observed 20/100 baseline, 85/100 partial-credit clip and 100/100 separate completion | More explicit feedback about what a learner has and has not completed |
| Minimize permissions and control lab lifecycle | Restricted instructor SSH, IMDSv2, encrypted EBS, configurable EC2 termination; full stack deletion is manual and verification remains pending | Reduced exposure and better control over unnecessary compute spend |
| Support retry and future portability | Reset helper, versioned challenge and report; reusable YAML and separated CTFd portal | Foundation for repeatable exercises without claiming multi-cloud or multi-tenant support |

This draft maps the team's recorded first-meeting advice to implemented decisions. It is not a record of a second meeting or new mentor feedback.

### Second meeting agenda

Show Wayne the deployed portal, architecture diagram, CloudFormation template, partial-credit video and successful grading evidence. Ask whether the prototype addresses the intended learning loop and what single improvement would make it more useful to an instructor. Ask for feedback on the supervised pilot and teardown design.

After the meeting, record the date, his actual feedback, one decision it changed, each student's reflection and a practical next step. This will support the one-page impact recap promised in the course mentorship materials.
