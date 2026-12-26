{smcl}
{* *! version 0.7.2-doc 26dec2026}{...}
{vieweralsosee "ecobounds" "help ecobounds"}{...}
{vieweralsosee "ecobounds_examples" "help ecobounds_examples"}{...}
{vieweralsosee "ecobounds_methods" "help ecobounds_methods"}{...}
{vieweralsosee "ecobounds_postestimation" "help ecobounds_postestimation"}{...}
{vieweralsosee "ecobounds_troubleshooting" "help ecobounds_troubleshooting"}{...}
{viewerjumpto "Overview" "ecobounds_getting_started##overview"}{...}
{viewerjumpto "Installation" "ecobounds_getting_started##installation"}{...}
{viewerjumpto "Prepare your data" "ecobounds_getting_started##prepare_your_data"}{...}
{viewerjumpto "First example" "ecobounds_getting_started##first_example"}{...}
{viewerjumpto "Which command?" "ecobounds_getting_started##which_command"}{...}
{viewerjumpto "Interpretation" "ecobounds_getting_started##interpretation"}{...}
{viewerjumpto "Also see" "ecobounds_getting_started##also_see"}{...}
{viewerjumpto "Author" "ecobounds_getting_started##author"}{...}

{title:Getting started with ECOBOUNDS}

{pstd}
Documentation revision 0.7.2-doc | computational build 0.7.1 | Stata 17 or later.{p_end}
{marker overview}{...}
{title:Overview}

{pstd}
Use ECOBOUNDS when unit-level outcomes under several states are known or constructed, but their latent assignment is only partially observed. The estimand is a weighted mean or a common-coupling contrast.{p_end}

{marker installation}{...}
{title:Installation}

{p 8 8 2}
{cmd:ssc install ecobounds}{p_end}
{p 8 8 2}
{cmd:ecobounds buildinfo}{p_end}
{p 8 8 2}
{cmd:help ecobounds}{p_end}
{pstd}
The SSC command installs the currently published version. The updated documentation can also be installed from the local source directory or the project repository. Its buildinfo intentionally reports 0.7.1.{p_end}

{marker prepare_your_data}{...}
{title:Prepare your data}

{pstd}
Create one row per unit-state, including forbidden states; use numeric keys, positive unit weights constant within ID, a group constant within ID, and finite outcomes on allowed states. Create a separate group-state DTA file with lower and upper shares or explicitly select unrestricted. Do not divide weights by the number of repeated states.{p_end}

{marker first_example}{...}
{title:First example}

{pstd}
Run the following examples as complete do-files in a disposable session. They clear or replace the current dataset. Temporary files are used; local macros must remain in the same do-file. The assertions compare synthetic reference values, not real-world estimates.{p_end}
{title:Unrestricted}
{p 8 8 2}
{cmd:version 17.0}{p_end}
{p 8 8 2}
{cmd:set more off}{p_end}
{p 8 8 2}
{cmd:set varabbrev off}{p_end}
{p 8 8 2}
{cmd:clear}{p_end}
{p 8 8 2}
{cmd:set obs 4}{p_end}
{p 8 8 2}
{cmd:gen long hhid=ceil(_n/2)}{p_end}
{p 8 8 2}
{cmd:gen byte state=mod(_n-1,2)}{p_end}
{p 8 8 2}
{cmd:gen byte grp=1}{p_end}
{p 8 8 2}
{cmd:gen double wt=1}{p_end}
{p 8 8 2}
{cmd:gen double loss=10*hhid*(1+2*state)}{p_end}
{p 8 8 2}
{cmd:ecobounds solve loss, id(hhid) group(grp) state(state) ///}{p_end}
{p 8 8 2}
{cmd:    weight(wt) unrestricted}{p_end}
{p 8 8 2}
{cmd:assert abs(r(lower)-15)<1e-8 & abs(r(upper)-45)<1e-8}{p_end}
{pstd}
The same scripts are included in the Phase 13A validation package. The Phase 13A native example suite passed; the author confirmed correct Viewer rendering.{p_end}

{marker which_command}{...}
{title:Which command?}

{phang}
{bf:Known roster, unknown assignment} {help ecobounds} solve or compare.{p_end}
{phang}
{bf:Observed IID state counts} {help ecobounds_infer}.{p_end}
{phang}
{bf:Known finite types, two samples} {help ecobounds_popinfer}.{p_end}
{phang}
{bf:External jointly valid bands} {help ecobounds_bandinfer}.{p_end}
{phang}
{bf:Independent bounded clusters or draws} {help ecobounds_clusterbands} or {help ecobounds_costbands}.{p_end}
{phang}
{bf:Two-group vulnerability} {help ecobounds_gap} and its inference tools.{p_end}
{phang}
{bf:Stylized energy welfare costs} {help ecobounds_cv}.{p_end}

{marker interpretation}{...}
{title:Interpretation}

{pstd}
An identification interval measures what is compatible with the maintained assumptions, not sampling uncertainty. Report its endpoints, the assumptions and the weighting population. Use inference only when the corresponding sampling assumptions hold.{p_end}

{marker also_see}{...}
{title:Also see}

{pstd}
{help ecobounds}; {help ecobounds_examples}; {help ecobounds_methods}; {help ecobounds_postestimation}; {help ecobounds_troubleshooting}.{p_end}

{marker author}{...}
{title:Author}

{pstd}
Badreddine (Badr) Aboufarasse, PhD. Bordeaux School of Economics (affiliated researcher), France. {browse "https://orcid.org/0009-0001-1209-8872":ORCID}.{p_end}
{pstd}
{browse "https://aboufarasse.github.io/ecobounds/":Official website and manual}; {browse "https://github.com/ABOUFARASSE/ecobounds":repository}; {browse "https://doi.org/10.5281/zenodo.25656569":software DOI for computational release 0.7.1}.{p_end}
{pstd}
Documentation revision 0.7.2-doc; computational build 0.7.1. No algorithm has been changed. Phase 13A native tests passed on Stata 17 IC for Windows; Viewer rendering was confirmed by the author. MIT license.{p_end}
