# Validation record — ECOBOUNDS 0.7.1

26 December 2026. **Final build 0.7.1 passed the native suite, isolated installation and direct reference-state retry diagnostic.** The 0.7.1 computational implementation is byte-identical to 0.7.1-rc3 except for the version header, build label/message and witness software-version metadata. The witness schema and legacy marker are unchanged.

## Native Stata evidence (0.7.1, 26 December 2026)
| Check | Result |
|---|---|
| Full suite | 19/19 blocks PASS (including preflight) |
| CORE | 120/120 scenarios PASS |
| H01 historical references | 55/55 fixtures PASS |
| H02-H11 | All PASS |
| IO, INTEGRITY, WITNESS, STRESS, LPREG, LPMULTI | All PASS |
| Isolated install | 22/22 ado/help paths; correct 0.7.1 build; gap smoke PASS |
| Normalized-mass retry | 12 uncertified initial LP solutions followed by 12 Mode 1 certificates in LPMULTI |
| Reference-state retry (Mode 2) | Direct test, four endpoints against independent scenario 18 references, PASS |
Environment: Stata 17 IC for Windows. These counts overlap; do not sum them into a total. Source logs were supplied by the author; they identify the build and paths, but are not a cryptographic attestation of the executed code. No unhandled terminal return code was observed. Deliberately invalid inputs were rejected as expected.

## Independent checks
Prior RC3 checks covered equivalent LP formulations and independent finite-state references. RC1 and RC2 had failures resolved by equivalent reduced-binary and multistate LP formulations respectively. The final 0.7.1 direct mode-2 diagnostic extracted the exact 103-line function from its source and checked four endpoints to tolerance 1e-6 * max(1, abs(reference)). This validates that scenario, not automatic dispatcher activation in all settings. Direct third-party Stata-package comparison, peer review, peak-memory profiling and native testing on other editions/operating systems are not claimed. A historical unrelated Stata I/O issue was reproducible using native save/use alone; the RC3 I/O tests passed.

## Interpretation
Bounds are sharp for the stated feasible probability coupling with fixed admissible states, margins and costs, up to numerical tolerances. They are not generally sharp for indivisible deterministic assignments. Confidence projections are only valid under the assumptions documented in each command. Witness reports check feasibility/consistency, not optimality or authenticity of edited files. Nonzero solver returns are not results. No general causal or survey-design guarantee.

## Availability
The public archive includes no raw survey microdata or author machine logs. Native validation evidence and regression fixtures remain in a separate author-only archive. No SSC acceptance or listing is claimed.

## Extended manual checks (author-reported, 26 December 2026)

The author supplied the following native Stata CSV output after using the parser-corrected runner:

| Block | Return code | Status |
|---|---:|---|
| A1 | 0 | PASS |
| A2 | 0 | PASS |
| A3 | 0 | PASS |
| A4 | 0 | PASS |
| A5 | 0 | PASS |
| A6 | 0 | PASS |

The author separately confirmed the message WITNESS VALIDATION PASS after executing the complete standalone witness example (expected endpoints 25 and 35 and input-data comparison). The full new manual log was not supplied, so these results are reported at the status level, not independently audited against the logged commands. The first runner stopped at a nested input/end block during program definition; the corrected runner replaced ten such data blocks with equivalent generate/replace statements. No computational ado files changed. The new counts overlap conceptually with earlier tests and are not additive. The command-name preflight is still pending.

The [extended user manual](docs/USER_MANUAL.pdf) and [replication archive](docs/ECOBOUNDS_0.7.1_MANUAL_REPLICATION.zip) are documentation supplements on main; the published v0.7.1 software is unchanged. Version DOI: https://doi.org/10.5281/zenodo.25656569.
