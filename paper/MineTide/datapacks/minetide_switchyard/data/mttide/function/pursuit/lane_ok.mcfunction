execute unless entity @s[x=-32,y=32,z=-32,dx=191,dy=94,dz=191] run return 0
$execute positioned $(x) $(y) $(z) unless entity @s[distance=..2.85] run return 0
$execute positioned $(x) $(y) $(z) unless block ~ ~1 ~ #mttide:sight run return 0
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #minecraft:stairs run return 1
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #minecraft:slabs run return 1
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #mttide:sight unless block ~ ~-1 ~ #mttide:sight run return 1
return 0
