# Catalog expansion — deployment guide

The 17 additional entries in [expanded-challenges.json](expanded-challenges.json) supplement the existing three. [Instructor solutions and acceptance criteria](EXPANDED-CATALOG.md) accompany every entry. No new AWS infrastructure is required beyond the existing optional module.

The browser operator may add these to the existing CTFd installation using the admin panel or the existing seeder, specifying `--manifest expanded-challenges.json` on the hosting guest. It creates hidden challenges with three free hints and unique instructor-issued static codes; it skips exact same names. Do not overwrite the existing three or their scores. Review the imported entries for correct formatting, prerequisites and completion mechanisms, then publish all 17 for the supervised pilot. The project owner will conduct hands-on testing afterward; full challenge validation remains pending. Record any defects in development notes rather than adding repetitive warnings to learner-facing content. Add difficulty labels and collapsible solutions without completion codes. The manifest's solution field is documentation for the operator; the seeder does not automatically install solutions.

Professional tool report-analysis activities use synthetic evidence. Live ScoutSuite requires an approved scoped read-only environment; live Pacu requires a separately authorized isolated test account and agreed rules of engagement. Neither tool is installed by this catalog. Do not run account-wide tooling in AWS Academy or place credentials on the public CTFd server. Existing machine graders remain unchanged.

No AI integration, automatic provisioning, or new AWS resources are introduced by this change.
