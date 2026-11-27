$execute positioned $(xlo) $(y) $(zlo) unless function mttide:field/$(test) run return 0
$execute unless score #xlo mt.field = #xhi mt.field positioned $(xhi) $(y) $(zlo) unless function mttide:field/$(test) run return 0
$execute unless score #zlo mt.field = #zhi mt.field positioned $(xlo) $(y) $(zhi) unless function mttide:field/$(test) run return 0
$execute unless score #xlo mt.field = #xhi mt.field unless score #zlo mt.field = #zhi mt.field positioned $(xhi) $(y) $(zhi) unless function mttide:field/$(test) run return 0
return 1
