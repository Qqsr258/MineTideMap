$execute positioned $(x) $(y) $(z) unless block ~ ~ ~ #mttide:maps/shaft/field/clear run return 0
$execute positioned $(x) $(y) $(z) unless block ~ ~1 ~ #mttide:maps/shaft/field/clear run return 0
$execute positioned $(x) $(y) $(z) if block ~ ~-1 ~ #mttide:maps/shaft/field/clear run return 0
$data modify storage mttide:smooth target set value {x:$(x),y:$(feet),z:$(z),offset:"~ ~ ~"}
function mttide:smooth/assign
