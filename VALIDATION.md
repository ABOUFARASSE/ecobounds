# Validation status — 0.7.0-beta (24 December 2026)

- Historical predecessor evidence: 1,534 cumulative native technical scenarios (including 500 independent LP benchmark cases), not a single beta run; 1,515 empirical configurations and 202 projections in the separate IES/GHS application.
- Beta installation: all 11 ado and 11 help files found; build identifier confirmed. First beta run passed 844 scenarios before an export failed with r(603); output directory creation was added. Subsequent runs encountered r(688) at different fixtures (40, 21, 6). The last log confirms the new StataTemp directory and five completed fixtures.
- User then reproduced r(688) using only native Stata save/use on synthetic data. This establishes that ecobounds is not necessary to reproduce the error; the exact system cause remains unknown.
- Full beta regression is deferred by author decision. No new native execution in phase 8D. Stata 17 syntax target, native evidence Stata 18 MP only. No direct competitor execution or peer review. No DOI or SSC listing.
- Algorithms unchanged in phase 8D. Documentation and distribution metadata only. Historical logs retained in the private research archive; public bundle excludes personal filesystem logs and raw survey data.
