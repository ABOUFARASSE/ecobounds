version 17.0
clear all
set more off
set obs 1
ecobounds buildinfo
assert "`r(build)'"=="0.7.1"
ecobounds gap, cp(600) cn(400) dp(200) dn(50) total(150) delta(.1)
assert abs(r(lower)-.0347222222222222)<1e-8 & abs(r(upper)-.201388888888889)<1e-8
clear
set obs 4
gen long hhid=ceil(_n/2)
gen byte state=mod(_n-1,2)
gen byte grp=1
gen double wt=1
gen double loss=10*hhid*(1+2*state)
ecobounds solve loss, id(hhid) group(grp) state(state) weight(wt) unrestricted
assert abs(r(lower)-15)<1e-8 & abs(r(upper)-45)<1e-8
gen double alt=loss/2
ecobounds compare loss alt, id(hhid) group(grp) state(state) weight(wt) unrestricted
assert abs(r(lower)-7.5)<1e-8 & abs(r(upper)-22.5)<1e-8
display as result "ECOBOUNDS 0.7.1 QUICKSTART PASS"
