# ECOBOUNDS 0.7.2 — Phase 14D native release validation
Date: 27 December 2026. **Native release gate PASS**; the author confirmed the Viewer display and help links. SSC remains at version 0.7.1.

## Evidence and scope
The author-supplied native results were reviewed; the private evidence archive is retained by the author. Preflight logs identify Stata 17 / Windows / x86-64 and build 0.7.2. The installation log records 28 paths passing, buildinfo and gap example. All 11 installed .ado and 17 .sthlp match the Phase 14D publication payload after CRLF-to-LF normalization. This is post-run installed-file evidence, not cryptographic attestation of every execution step. Logs, survey-derived GHS fixtures and GHS output rows are kept private. Public synthetic output evidence: [validation/native_072](https://github.com/ABOUFARASSE/ecobounds/tree/main/validation/native_072). Public synthetic test suite: [ZIP](ECOBOUNDS_0.7.2_VALIDATION.zip). No independent new Stata execution by the assistant, peer review or certification on another platform.

## Native results
All 12 master blocks (INSTALL, PREFLIGHT, LEGACY450, MANUAL, EXAMPLES, EXTENDED, INFER, CLUSTER, SPECIAL, TIMING, GHS, SCALE) have rc=0 and PASS.

| Detailed block | Passing / planned |
|---|---:|
| Historical benchmarks | 450/450 |
| Manual | 6/6 |
| Examples | 14/14 |
| Extended | 599/599 |
| Infer | 63/63 |
| Cluster | 12/12 |
| Compensating variation | 60/60 |
| Gap projection | 40/40 |
| Joint | 9/9 |
| Timing | 180/180 |
| GHS | 33/33 |
| Scale | 324/324 |
| Total | 1790/1790 |

Counts are overlapping test records, not independent models; timing includes repeated runs and 30 warmups. The 9 deliberate negative extended tests returned their expected codes (six 498, three 908). All 54 zero-scale test intervals are exactly zero. All 12 saved witness/report tests pass.

| Gate | Observed maximum | Threshold |
|---|---:|---:|
| Extended normalized endpoint error | 8.479800784631442e-9 | 1e-6 |
| Extended feasibility residual | 4.76044601516179e-8 | 1e-7 |
| Scale normalized endpoint error | 1.0326053987315251e-8 | 1e-6 |
| Scale feasibility residual | 4.614981063966184e-9 | 1e-7 |
| Witness report normalized error | 1.4270713899195096e-9 | 1e-6 |

Comparison with full-precision development results: historical, infer, cluster, GHS and joint DTA records match exactly. Extended lower/upper endpoints differ by at most 1.7763568394002505e-15, normalized errors by at most 4.440892098500625e-17 and residuals by at most 2.220446049250313e-16. Scale endpoints match exactly; residual and report-error differences at most 5.551115123125783e-17 and 3.051757820985293e-17, respectively. All gates remain satisfied. No material numerical regression detected in these tests.

New descriptive timings (median across 25 measured runs per engine/size, milliseconds, excluding warmup):
| N | Binary | LP |
|---:|---:|---:|
| 8 | 9 | 12 |
| 32 | 11 | 17 |
| 128 | 15 | 25 |

Timing varies by execution environment and machine load; no causal performance improvement claim.

## Release decision
Release-labelled 0.7.2 passed the native gate. The source and help files are preserved byte-for-byte from the Phase 14D payload, including historical references to development evidence in the help files. Published on GitHub and Zenodo; the version-specific DOI is [10.5281/zenodo.25671857](https://doi.org/10.5281/zenodo.25671857). SSC remains at 0.7.1; the preceding DOI https://doi.org/10.5281/zenodo.25656569 identifies only that version. The Phase 14F documentation update does not change computational files or validation outputs. See [ARCHIVE_PROVENANCE.md](https://github.com/ABOUFARASSE/ecobounds/blob/main/ARCHIVE_PROVENANCE.md).

## Documentation revision — 27 December 2026

The 11 computational ado files (build 0.7.2), installation manifest and example distributed with the package are byte-identical to the previous distribution. All 17 Stata help files were revised and the extended 25-page manual (PDF and LaTeX) was updated. The native author-executed documentation suite passed 55/55 records: 28 source paths, 1 build assertion, 14 help examples, 10 manual examples, 1 expected-error family and 1 SSC example. The author confirmed correct help rendering; external links were not individually verified by this native test. The tests are overlapping checks, not independent observations. A private log clock discrepancy prevents independently establishing the exact execution date. No raw survey data or private machine logs are published.

The previous computational release validation is retained above as historical evidence. A subsequent author-executed Stata 18 Windows computational gate also passed 16/16 blocks (1,757 overlapping baseline records and five targeted checks); see the revised manual for scope. These counts must not be added together. The original release DOI remains 10.5281/zenodo.25671857; the revised documentation is a separate archival snapshot, not an altered historical tag. SSC distribution is controlled separately.

[Native documentation results](https://github.com/ABOUFARASSE/ecobounds/blob/main/validation/native_documentation_072/results.csv) · [Test suite](ECOBOUNDS_0.7.2_DOCUMENTATION_CHECKS.zip).

## Archival citation of the validation evidence
The documentation revision (17 help pages, revised manual and 55 native documentation checks) is archived at [10.5281/zenodo.25692612](https://doi.org/10.5281/zenodo.25692612). The original release validation is associated with [10.5281/zenodo.25671857](https://doi.org/10.5281/zenodo.25671857); the all-version concept DOI [10.5281/zenodo.25656568](https://doi.org/10.5281/zenodo.25656568) is not an exact snapshot identifier. The author-supplied Zenodo JSON reports a ZIP checksum and size matching the prepared documentation archive. This is a bibliographic synchronization, not new Stata validation. No test results or computational files have changed.
