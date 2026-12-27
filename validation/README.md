# Native validation evidence — release 0.7.2

The author ran the full Phase 14D validation on 27 December 2026 in Stata 17 / Windows x86-64. The author subsequently confirmed correct Viewer display and help links. The supplied output archive was reviewed against the Phase 14D publication payload and reference records. Native installation files matched all 11 ado and 17 help files after CRLF-to-LF normalization. This is post-run evidence, not cryptographic attestation of every execution step.

- native_072/results_ALL.csv: the 12-block private master status (including GHS status only).
- native_072/install_paths.csv: the 28 installed-file checks, without paths.
- native_072/*.csv: original author-supplied synthetic/benchmark output rows, 1,757 records across 11 detailed test files, plus timing_summary.csv (derived timing summaries in original output).
- The additional 33 GHS aggregate-derived records passed but are not redistributed. Their fixtures, numeric output rows, plots, raw data, private machine logs, and installation tracker are excluded.
- Re-run the public synthetic suite from docs/ECOBOUNDS_0.7.2_VALIDATION.zip (11 master blocks; no GHS block). The public runner is the synthetic subset of the full private suite.

See ../VALIDATION.md for results, thresholds and limitations. The counts overlap; timing includes repeated runs and 30 warmups. No independent new Stata execution by the assistant or external certification is claimed.
