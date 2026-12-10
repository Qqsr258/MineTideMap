$execute positioned $(x) $(floor) $(z) unless function mttide:field/surface run return 0
$execute if score #height mt.field matches 2.. positioned $(x) $(floor) $(z) unless block ~ ~2 ~ #mttide:maps/shaft/field/clear run return 0
$execute if score #height mt.field matches 3.. positioned $(x) $(floor) $(z) unless block ~ ~3 ~ #mttide:maps/shaft/field/clear run return 0
return 1
