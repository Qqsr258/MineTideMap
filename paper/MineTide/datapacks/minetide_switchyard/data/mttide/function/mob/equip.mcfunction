execute if score #tier mt.wave matches 0 run function mttide:mob/tier_0
execute if score #tier mt.wave matches 1 run function mttide:mob/tier_1
execute if score #tier mt.wave matches 2 run function mttide:mob/tier_2
execute if score #tier mt.wave matches 3 run function mttide:mob/tier_3
execute if score #tier mt.wave matches 4 run function mttide:mob/tier_4
execute if score #tier mt.wave matches 5 run function mttide:mob/tier_5
scoreboard players operation @s mt.tier = #tier mt.wave
tag @s[type=minecraft:husk] add mt.husk_gear
data merge entity @s {"Bukkit.Aware":0b}
