{smcl}
{* *! version 0.7.2-doc 26dec2026}{...}
{vieweralsosee "ecobounds" "help ecobounds"}{...}
{vieweralsosee "ecobounds_getting_started" "help ecobounds_getting_started"}{...}
{vieweralsosee "ecobounds_cv" "help ecobounds_cv"}{...}
{vieweralsosee "ecobounds_infer" "help ecobounds_infer"}{...}
{vieweralsosee "ecobounds_gap" "help ecobounds_gap"}{...}
{viewerjumpto "Example catalogue" "ecobounds_examples##example_catalogue"}{...}
{viewerjumpto "Multistate example" "ecobounds_examples##multistate_example"}{...}
{viewerjumpto "Remaining examples" "ecobounds_examples##remaining_examples"}{...}
{viewerjumpto "Interpretation" "ecobounds_examples##interpretation"}{...}
{viewerjumpto "Also see" "ecobounds_examples##also_see"}{...}
{viewerjumpto "Author" "ecobounds_examples##author"}{...}

{title:ECOBOUNDS -- Replicable synthetic examples}

{pstd}
Documentation revision 0.7.2-doc | computational build 0.7.1 | Stata 17 or later.{p_end}
{marker example_catalogue}{...}
{title:Example catalogue}

{phang}
{bf:unrestricted.do} Two households, no share restrictions; [15,45].{p_end}
{phang}
{bf:core.do} Exact shares, comparison, feasibility and witness.{p_end}
{phang}
{bf:groups_multistate.do} Multiple groups and state counts; binary versus LP where applicable.{p_end}
{phang}
{bf:cv.do} Stylized welfare costs followed by allocation.{p_end}
{phang}
{bf:infer.do} Fixed-roster categorical uncertainty.{p_end}
{phang}
{bf:popinfer.do} Population type-state projection.{p_end}
{phang}
{bf:clusterbands.do} Independent bounded cluster shares.{p_end}
{phang}
{bf:costbands.do} Independent bounded draws.{p_end}
{phang}
{bf:joint_bands.do} Joint margin and cost confidence projection.{p_end}
{phang}
{bf:gap.do} Two-group vulnerability identification.{p_end}
{phang}
{bf:gapinfer.do} Binomial vulnerability inference.{p_end}
{phang}
{bf:gapproj.do} External vulnerability bands.{p_end}
{phang}
{bf:gapbands.do} Independent weighted cluster vulnerability.{p_end}

{marker multistate_example}{...}
{title:Multistate example}

{pstd}
Run the following examples as complete do-files in a disposable session. They clear or replace the current dataset. Temporary files are used; local macros must remain in the same do-file. The assertions compare synthetic reference values, not real-world estimates.{p_end}
{title:Groups multistate}
{p 8 8 2}
{cmd:version 17.0}{p_end}
{p 8 8 2}
{cmd:set more off}{p_end}
{p 8 8 2}
{cmd:set varabbrev off}{p_end}
{p 8 8 2}
{cmd:clear}{p_end}
{p 8 8 2}
{cmd:set obs 8}{p_end}
{p 8 8 2}
{cmd:gen double hhid=1}{p_end}
{p 8 8 2}
{cmd:quietly replace hhid=2 in 3/4}{p_end}
{p 8 8 2}
{cmd:quietly replace hhid=3 in 5/6}{p_end}
{p 8 8 2}
{cmd:quietly replace hhid=4 in 7/8}{p_end}
{p 8 8 2}
{cmd:gen double grp=1}{p_end}
{p 8 8 2}
{cmd:quietly replace grp=2 in 5/8}{p_end}
{p 8 8 2}
{cmd:gen double state=0}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 2}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 4}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 6}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 8}{p_end}
{p 8 8 2}
{cmd:gen double wt=1}{p_end}
{p 8 8 2}
{cmd:quietly replace wt=2 in 5/8}{p_end}
{p 8 8 2}
{cmd:gen double loss=10}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=30 in 2}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=20 in 3}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=60 in 4}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=20 in 5}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=40 in 6}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=30 in 7}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=70 in 8}{p_end}
{p 8 8 2}
{cmd:tempfile base m}{p_end}
{p 8 8 2}
{cmd:save "`base'"}{p_end}
{p 8 8 2}
{cmd:clear}{p_end}
{p 8 8 2}
{cmd:set obs 4}{p_end}
{p 8 8 2}
{cmd:gen double grp=1}{p_end}
{p 8 8 2}
{cmd:quietly replace grp=2 in 3/4}{p_end}
{p 8 8 2}
{cmd:gen double state=0}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 2}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 4}{p_end}
{p 8 8 2}
{cmd:gen double lower=.5}{p_end}
{p 8 8 2}
{cmd:gen double upper=.5}{p_end}
{p 8 8 2}
{cmd:save "`m'"}{p_end}
{p 8 8 2}
{cmd:use "`base'", clear}{p_end}
{p 8 8 2}
{cmd:ecobounds solve loss, id(hhid) group(grp) state(state) weight(wt) ///}{p_end}
{p 8 8 2}
{cmd:    margins("`m'")}{p_end}
{p 8 8 2}
{cmd:matrix Q=r(groups)}{p_end}
{p 8 8 2}
{cmd:assert abs(r(lower)-(31.6666666667))<1e-6 & abs(r(upper)-(41.6666666667))<1e-6}{p_end}
{p 8 8 2}
{cmd:assert abs(Q[1,4]-25)<1e-6 & abs(Q[1,5]-35)<1e-6}{p_end}
{p 8 8 2}
{cmd:assert abs(Q[2,4]-35)<1e-6 & abs(Q[2,5]-45)<1e-6}{p_end}
{p 8 8 2}
{cmd:ecobounds solve loss, id(hhid) group(grp) state(state) weight(wt) ///}{p_end}
{p 8 8 2}
{cmd:    margins("`m'") method(lp)}{p_end}
{p 8 8 2}
{cmd:assert abs(r(lower)-(31.6666666667))<1e-6 & abs(r(upper)-(41.6666666667))<1e-6}{p_end}
{p 8 8 2}
{cmd:clear}{p_end}
{p 8 8 2}
{cmd:set obs 9}{p_end}
{p 8 8 2}
{cmd:gen double hhid=1}{p_end}
{p 8 8 2}
{cmd:quietly replace hhid=2 in 4/6}{p_end}
{p 8 8 2}
{cmd:quietly replace hhid=3 in 7/9}{p_end}
{p 8 8 2}
{cmd:gen double grp=1}{p_end}
{p 8 8 2}
{cmd:gen double state=0}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 2}{p_end}
{p 8 8 2}
{cmd:quietly replace state=2 in 3}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 5}{p_end}
{p 8 8 2}
{cmd:quietly replace state=2 in 6}{p_end}
{p 8 8 2}
{cmd:quietly replace state=1 in 8}{p_end}
{p 8 8 2}
{cmd:quietly replace state=2 in 9}{p_end}
{p 8 8 2}
{cmd:gen double wt=1}{p_end}
{p 8 8 2}
{cmd:gen double allowed=1}{p_end}
{p 8 8 2}
{cmd:quietly replace allowed=0 in 3}{p_end}
{p 8 8 2}
{cmd:gen double loss=0}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=4 in 2}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=12 in 3}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=2 in 4}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=7 in 5}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=9 in 6}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=3 in 7}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=8 in 8}{p_end}
{p 8 8 2}
{cmd:quietly replace loss=20 in 9}{p_end}
{p 8 8 2}
{cmd:tempfile b3 m3}{p_end}
{p 8 8 2}
{cmd:save "`b3'"}{p_end}
{p 8 8 2}
{cmd:clear}{p_end}
{p 8 8 2}
{cmd:set obs 3}{p_end}
{p 8 8 2}
{cmd:gen byte grp=1}{p_end}
{p 8 8 2}
{cmd:gen byte state=_n-1}{p_end}
{p 8 8 2}
{cmd:gen double lower=1/3}{p_end}
{p 8 8 2}
{cmd:gen double upper=lower}{p_end}
{p 8 8 2}
{cmd:save "`m3'"}{p_end}
{p 8 8 2}
{cmd:use "`b3'", clear}{p_end}
{p 8 8 2}
{cmd:ecobounds solve loss, id(hhid) group(grp) state(state) ///}{p_end}
{p 8 8 2}
{cmd:    weight(wt) allowed(allowed) margins("`m3'") method(lp)}{p_end}
{p 8 8 2}
{cmd:assert abs(r(lower)-16/3)<1e-6 & abs(r(upper)-9)<1e-6}{p_end}
{pstd}
The same scripts are included in the Phase 13A validation package. The Phase 13A native example suite passed; the author confirmed correct Viewer rendering.{p_end}

{marker remaining_examples}{...}
{title:Remaining examples}

{pstd}
Complete executable scripts are included in the Phase 13A package; individual command help includes the corresponding example. All examples use synthetic data, so no restricted data are needed. Check assertions before adapting to substantive data.{p_end}

{marker interpretation}{...}
{title:Interpretation}

{pstd}
Do not interpret the synthetic numerical results as empirical estimates. The example scripts clear data and set varabbrev off.{p_end}

{marker also_see}{...}
{title:Also see}

{pstd}
{help ecobounds}; {help ecobounds_getting_started}; {help ecobounds_cv}; {help ecobounds_infer}; {help ecobounds_gap}; {help ecobounds_bandinfer}.{p_end}

{marker author}{...}
{title:Author}

{pstd}
Badreddine (Badr) Aboufarasse, PhD. Bordeaux School of Economics (affiliated researcher), France. {browse "https://orcid.org/0009-0001-1209-8872":ORCID}.{p_end}
{pstd}
{browse "https://aboufarasse.github.io/ecobounds/":Official website and manual}; {browse "https://github.com/ABOUFARASSE/ecobounds":repository}; {browse "https://doi.org/10.5281/zenodo.25656569":software DOI for computational release 0.7.1}.{p_end}
{pstd}
Documentation revision 0.7.2-doc; computational build 0.7.1. No algorithm has been changed. Phase 13A native tests passed on Stata 17 IC for Windows; Viewer rendering was confirmed by the author. MIT license.{p_end}
