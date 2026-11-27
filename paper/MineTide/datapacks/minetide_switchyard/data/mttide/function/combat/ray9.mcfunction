execute unless block ~ ~ ~ #mttide:sight run return 0
execute positioned ~ ~-1.74 ~ if entity @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..0.23,limit=1] run return run function mttide:combat/contact
execute positioned ^ ^ ^0.2 run function mttide:combat/ray10
