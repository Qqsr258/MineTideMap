execute unless score #awake mtn.wind_used matches 1 run return 0
execute as @e[type=minecraft:allay,tag=mtn.wind_ear] run data merge entity @s {NoAI:1b}
execute as @e[type=minecraft:allay,tag=mtn.wind_ear] run data modify entity @s listener set value {selector:{tick:-1L},event_delay:0}
tag @e[type=minecraft:allay,tag=mtn.wind_ear] add mtn.wind_asleep
scoreboard players set #awake mtn.wind_used 0
scoreboard players set #service mtn.wind_used 0
