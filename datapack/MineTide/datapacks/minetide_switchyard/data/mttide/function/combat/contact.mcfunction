execute at @s if predicate mttide:in_team_base run return 0
scoreboard players set #struck mt.vec 0
execute if score @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] mt.tier matches 0 store success score #struck mt.vec run damage @s 2 minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] mt.tier matches 1 store success score #struck mt.vec run damage @s 3 minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] mt.tier matches 2 store success score #struck mt.vec run damage @s 4 minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] mt.tier matches 3 store success score #struck mt.vec run damage @s 6 minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] mt.tier matches 4 store success score #struck mt.vec run damage @s 8 minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] mt.tier matches 5 store success score #struck mt.vec run damage @s 10 minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score #struck mt.vec matches 1 run function mttide:pursuit/on_hit
execute if score #struck mt.vec matches 1 run scoreboard players add #hits mt.wave 1
execute if score #struck mt.vec matches 1 run playsound minecraft:entity.player.attack.strong hostile @a[distance=..12] ~ ~ ~ 0.45 0.75
