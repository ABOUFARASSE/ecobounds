{smcl}
{* *! version 0.7.2-doc 26dec2026}{...}
{vieweralsosee "ecobounds" "help ecobounds"}{...}
{vieweralsosee "ecobounds_getting_started" "help ecobounds_getting_started"}{...}
{vieweralsosee "ecobounds_examples" "help ecobounds_examples"}{...}
{vieweralsosee "ecobounds_methods" "help ecobounds_methods"}{...}
{vieweralsosee "ecobounds_postestimation" "help ecobounds_postestimation"}{...}
{viewerjumpto "Installation and help" "ecobounds_troubleshooting##installation_and_help"}{...}
{viewerjumpto "Data diagnostics" "ecobounds_troubleshooting##data_diagnostics"}{...}
{viewerjumpto "Return codes" "ecobounds_troubleshooting##return_codes"}{...}
{viewerjumpto "Numerical diagnostics" "ecobounds_troubleshooting##numerical_diagnostics"}{...}
{viewerjumpto "Validation" "ecobounds_troubleshooting##validation"}{...}
{viewerjumpto "Also see" "ecobounds_troubleshooting##also_see"}{...}
{viewerjumpto "Author" "ecobounds_troubleshooting##author"}{...}

{title:ECOBOUNDS -- Diagnostics and troubleshooting}

{pstd}
Documentation revision 0.7.2-doc | computational build 0.7.1 | Stata 17 or later.{p_end}
{marker installation_and_help}{...}
{title:Installation and help}

{p 8 8 2}
{cmd:which ecobounds}{p_end}
{p 8 8 2}
{cmd:findfile ecobounds.sthlp}{p_end}
{p 8 8 2}
{cmd:ecobounds buildinfo}{p_end}
{p 8 8 2}
{cmd:help ecobounds}{p_end}
{pstd}
Check that the reported ado and help paths are the intended installation. Close and reopen the help tab after replacing documentation. The documentation revision and calculation build are deliberately distinct.{p_end}

{marker data_diagnostics}{...}
{title:Data diagnostics}

{pstd}
Check numeric IDs, unique ID-state pairs, constant within-ID group and weight, rectangular group-state grids, finite allowed outcomes, binary allowed, and at least one allowed state per ID. Margin keys must match exactly. Use ecobounds check with the same model options.{p_end}

{marker return_codes}{...}
{title:Return codes}

{phang}
{bf:198} Invalid syntax/options or incompatible option combinations.{p_end}
{phang}
{bf:459} May indicate structurally inconsistent inputs or witness data.{p_end}
{phang}
{bf:498} May indicate incompatible constraints or failure to certify a numerical solution. Examine the actual error; do not conclude infeasibility from code alone.{p_end}
{phang}
{bf:908} May indicate the maxcells dense coefficient guard.{p_end}
{phang}
{bf:2000} Empty sample.{p_end}
{phang}
{bf:601} Missing file; check paths.{p_end}
{phang}
{bf:602} Existing output file without replace.{p_end}
{pstd}
Other Stata return codes can occur. Record the full error, command, build, operating system and a minimal synthetic example.{p_end}

{marker numerical_diagnostics}{...}
{title:Numerical diagnostics}

{pstd}
Use method(lp) for a binary cross-check where feasible; compare endpoints, not particular witnesses. Avoid increasing tolerance to conceal inconsistency. Dense LPs may exceed memory even below maxcells. Include solver output in a bug report.{p_end}

{marker validation}{...}
{title:Validation}

{pstd}
Run examples as full do-files in a disposable session. The Phase 13A validation suite temporarily installs a local copy and checks execution, paths, and build. Inspect each help page in Viewer separately for rendering and navigation.{p_end}

{marker also_see}{...}
{title:Also see}

{pstd}
{help ecobounds}; {help ecobounds_getting_started}; {help ecobounds_examples}; {help ecobounds_methods}; {help ecobounds_postestimation}.{p_end}

{marker author}{...}
{title:Author}

{pstd}
Badreddine (Badr) Aboufarasse, PhD. Bordeaux School of Economics (affiliated researcher), France. {browse "https://orcid.org/0009-0001-1209-8872":ORCID}.{p_end}
{pstd}
{browse "https://aboufarasse.github.io/ecobounds/":Official website and manual}; {browse "https://github.com/ABOUFARASSE/ecobounds":repository}; {browse "https://doi.org/10.5281/zenodo.25656569":software DOI for computational release 0.7.1}.{p_end}
{pstd}
Documentation revision 0.7.2-doc; computational build 0.7.1. No algorithm has been changed. Phase 13A native tests passed on Stata 17 IC for Windows; Viewer rendering was confirmed by the author. MIT license.{p_end}
