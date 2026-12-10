$execute positioned $(x) $(y) $(z) if entity @s[distance=..0.015] run return run function mttide:shaft/dual/reached
data modify storage mttide:smooth target set from storage mttide:dual loc
data modify storage mttide:smooth target.offset set value "~ ~ ~"
function mttide:smooth/assign
