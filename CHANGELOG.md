# ECOBOUNDS 0.7.2 — numerical robustness and documentation

- Correct small-objective scaling in all four existing normalization paths. Zero objectives retain feasibility checks.
- No changes to the mathematical model, feasible set, solver tolerances, retry logic, witness schema, or command interface.
- Eleven ado modules, seventeen help pages, extended manual, and synthetic scientific validation suite.
- Phase 14D final release evidence (27 December 2026, Stata 17 Windows x86-64): 12/12 native blocks and 1,790/1,790 overlapping detailed records; 28/28 installed ado/help paths; author-confirmed Viewer rendering and help links. See VALIDATION.md and the public synthetic validation evidence.
- Stata 17+, MIT, no third-party Stata packages.
- GitHub and Zenodo distribution; SSC stays at 0.7.1. No claim of peer review or cross-platform certification.
- Curated release asset excludes raw microdata and survey-derived fixtures. Published 0.7.2 DOI: https://doi.org/10.5281/zenodo.25671857. Previous DOI 10.5281/zenodo.25656569 identifies 0.7.1 only.

## 0.7.2 — documentation update (2026-12-27, Phase 14F)
- Add version-specific DOI, restore metadata file, update manual and website citation, and record archive provenance. No computational change, no new native run, no SSC update. Original tag and release assets preserved.

## Historical changelog
# Changelog

## 0.7.2-doc (2026-12-26; computational build remains 0.7.1)
- Rewrites the eleven command help files and adds six cross-cutting navigation pages.
- Adds thirteen synthetic examples and a reproducible installation and regression suite.
- Phase 13A RC1: 43/43 native checks PASS; author confirmed Viewer rendering. Final status/label edits only in Phase 13B.
- All eleven ado files match both the original SSC submission and the GitHub main branch byte for byte.
- Aligns website, README, manual and local package descriptor with the documentation revision and author-confirmed SSC availability. Frozen tag and software DOI unchanged.

## Documentation refresh on main (2026-12-26; software remains 0.7.1)
- Adds the version DOI and pinned GitHub installation instructions.
- Publishes the extended user manual and synthetic application replication archive.
- Records author-reported A1–A6 PASS and standalone witness PASS, with evidence limitations.
- Updates the project website without changing its visual style or Google verification metadata. No changes to the immutable release tag, archive, or Stata computational code.

## 0.7.1 (2026-12-26)
- Promotes validated 0.7.1-rc3 numerical implementation with no computational edits.
- Updates build and witness software labels; schema unchanged.
- Synchronizes help, package metadata, citation, user guide, and synthetic examples.
- Final native Stata 17 IC Windows suite, isolated install and direct Mode 2 diagnostic passed. Provides separate public, SSC source and private validation distributions.

## 0.7.1-rc3
- Equivalent normalized joint-mass and reference-state LP retries for uncertified multistate solutions.
- Native Stata 17 IC Windows full suite PASS.

## 0.7.1-rc2
- Equivalent reduced binary LP formulation; native multistate regression failure remained.

## 0.7.1-rc1
- Pre-SSC audit candidate; native LP failures identified.

## 0.7.0-beta
- Earlier GitHub public beta; superseded by 0.7.1.

## 0.7.2 — documentation revision (27 December 2026)
- Revised 17 SMCL help pages, clarified syntax, options, returned results, assumptions and limitations.
- Updated the 25-page user manual (PDF and LaTeX), with expanded examples, numerical evidence and interpretation.
- Added a reproducible synthetic documentation-test suite and author-executed 55/55 result CSV.
- No changes to the 11 ado programs, computational build, package manifest or SSC distribution. The original release tag and DOI continue to identify the original snapshot.

## Bibliographic synchronization — 27 December 2026
- Documentation revision 0.7.2-doc published at [10.5281/zenodo.25692612](https://doi.org/10.5281/zenodo.25692612); all-version concept DOI [10.5281/zenodo.25656568](https://doi.org/10.5281/zenodo.25656568).
- The original software DOI [10.5281/zenodo.25671857](https://doi.org/10.5281/zenodo.25671857), historical release DOI [10.5281/zenodo.25656569](https://doi.org/10.5281/zenodo.25656569), version 0.7.2, computational source, help, manual PDF/LaTeX, tests, and SSC distribution are unchanged. Only citation metadata and cross-references on the current GitHub branch have been updated.
