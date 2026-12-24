version 17.0
* Requires ecobounds installed; does not change the active dataset.
ecobounds buildinfo
ecobounds gap, cp(600) cn(400) dp(200) dn(50) total(150) delta(.1)
assert abs(r(lower)-.0347222222222222)<1e-10
assert abs(r(upper)-.2013888888888889)<1e-10
return list
