scoreboard players operation #tier_checked mt.chase = #tier mt.wave
execute as @e[type=husk,tag=mt_tide] at @s unless score @s mt.tier = #tier mt.wave run function mttide:mob/strength
scoreboard players operation @e[type=skeleton,tag=mt_tide] mt.tier = #tier mt.wave
