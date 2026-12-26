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
The public archive includes no raw survey microdata or author machine logs. Native validation evidence and regression fixtures remain in a separate author-only archive. SSC availability has since been confirmed by the author; no peer-review endorsement is implied.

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

The author separately confirmed the message WITNESS VALIDATION PASS after executing the complete standalone witness example (expected endpoints 25 and 35 and input-data comparison). The full new manual log was not supplied, so these results are reported at the status level, not independently audited against the logged commands. The first runner stopped at a nested input/end block during program definition; the corrected runner replaced ten such data blocks with equivalent generate/replace statements. No computational ado files changed. The new counts overlap conceptually with earlier tests and are not additive. The author subsequently ran the command-name preflight before SSC submission.

The [extended user manual](docs/USER_MANUAL.pdf) and [replication archive](docs/ECOBOUNDS_0.7.1_MANUAL_REPLICATION.zip) are documentation supplements on main; the published v0.7.1 software is unchanged. Version DOI: https://doi.org/10.5281/zenodo.25656569.


## Documentation revision 0.7.2-doc (Phase 13A/13B)

The supplied native log, CSV and DTA were reconciled; all 43 blocks passed (return code 0):

| Check | Result |
|---|---:|
| Installed ado paths | 11/11 |
| Installed help paths | 17/17 |
| Computational build 0.7.1 | 1/1 |
| Synthetic examples | 13/13 |
| Negative-option block (five expected-error assertions) | 1/1 |
| Total | 43/43 |

Environment: Stata 17 IC, Windows, 26 December 2026. The supplied isolated-install ZIP passed CRC checks; all 28 ado/help files matched the RC1 candidate after CRLF normalization. Independently checked: all 11 release ado files match the original SSC submission and current GitHub main blob hashes exactly. The author confirmed correct help rendering; no page-by-page screenshots or completed Viewer checklist were supplied. The 187 lexical/structural checks also pass on the final Phase 13B help files. No algorithm, numerical example, SMCL navigation or option has changed between RC1 and this revision; only documentation release/status wording was edited. Final native re-run is recommended before sending SSC the update. The 43 results refer to RC1, not a second run of the final wording.

The validation scripts and public results summary are available in [documentation validation ZIP](docs/ECOBOUNDS_0.7.2-doc_HELP_VALIDATION.zip). Counts overlap with earlier validation; do not aggregate them. No raw logs, confidential data or cross-platform guarantees.
