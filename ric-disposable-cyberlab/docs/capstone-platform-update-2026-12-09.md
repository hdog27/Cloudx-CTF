# Capstone platform update — December 9, 2026

## Content changes

Applied to the existing CTFd installation rather than creating a replacement site:

- Getting Started uses the current repository guide with separate student and instructor paths, AWS access Step 0, personal-account caveats, and all 11 annotated screenshots. Relative guide links are converted to absolute repository/image links for the hosted page.
- Homepage preserves the existing Cloudx dark styling and branding, adds the architecture diagram, explains the training and assessment workflow, distinguishes EC2 termination from full stack deletion, and links to Challenges, Getting Started and GitHub.
- Existing challenge IDs 1–3 retain their identities, categories, points, completion flags and free hints. Descriptions add difficulty, realistic missions, objectives, prerequisites, assigned-lab access, required tasks, assessment instructions and collapsible solution walkthroughs. Solutions contain no instructor completion codes.
- [Content source bundle](ctfd-capstone-content.json) records the guide source, challenge descriptions and homepage additions.
- [ScoutSuite recommendation](scoutsuite-module-proposal.md) describes an intermediate assessment module. It remains a proposal, not a published functional exercise.

## Preservation and rollback

A CTFd export was created before changes using its native export routine; ZIP integrity passed. Application configuration and themes were archived separately on the existing host. Before the requested CTFd upgrade, the previous source commit and source archive, nginx configuration and previous Docker application image were retained for rollback. Backups contain private application data and must stay off GitHub.

Content edits update only the existing page content/format and challenge descriptions. No accounts, teams, submissions, scores, flags, hints, analytics settings or authentication settings are intentionally changed. No AWS infrastructure was created, no privileged endpoint added, and no personal-computer runtime dependency introduced.

## Validation scope

The user canceled learner testing and the broader validation checklist during this work. No non-administrator walkthrough, flag-submission test, AWS exercise run, image/navigation regression suite or formal restart persistence test was performed for this update. A successful content database commit is evidence of saving, not evidence that all learner interactions were tested.

## Still incomplete

- Optional AWS remediation module: live AWS validation pending; expected scores must not be presented as measured results.
- Whole-stack AWS cleanup: instructor-operated, with evidence still needed for the capstone.
- Portal provisioning, secure automatic score submission, AI grading and multi-tenant isolation: not implemented.
- ScoutSuite: proposal only; Pacu and advanced offensive labs deferred.

The Linux permissions lab's earlier AWS demonstration remains the functional capstone baseline; this update does not constitute a new AWS validation run.
