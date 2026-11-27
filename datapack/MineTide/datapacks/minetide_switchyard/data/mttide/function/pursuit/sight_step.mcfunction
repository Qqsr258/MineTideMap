execute unless block ~ ~ ~ #mttide:sight run return 0
execute positioned ~ ~-1.74 ~ if entity @s[distance=..0.24] run return 1
scoreboard players remove #sight_steps mt.ai 1
execute if score #sight_steps mt.ai matches 0 run return 0
execute positioned ^ ^ ^0.4 run return run function mttide:pursuit/sight_step
