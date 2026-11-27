execute unless entity @s[x=0,y=64,z=0,dx=127,dy=47,dz=127] run return 0
$execute positioned $(x) $(y) $(z) unless entity @s[distance=..2.85] run return 0
$execute positioned $(x) $(y) $(z) unless block ~ ~1 ~ #mttide:sight run return 0
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #minecraft:stairs run return 1
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #minecraft:slabs run return 1
$execute positioned $(x) $(y) $(z) if block ~ ~ ~ #mttide:sight unless block ~ ~-1 ~ #mttide:sight run return 1
return 0
