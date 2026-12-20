scoreboard players set @s mtn.rate 1
execute if score @s mtn.job matches 1 in minecraft:overworld positioned 49.5 77 140.5 run function mtnpc:forge/supervise_north
execute if score @s mtn.job matches 2 in minecraft:overworld positioned 111.5 77 140.5 run function mtnpc:forge/supervise_east
execute if score @s mtn.rate matches 1 unless entity @s[tag=mtj.idle] run function mtach:journal/slack
scoreboard players operation @s mtn.time -= @s mtn.rate
execute if score @s mtn.time matches ..-1 run scoreboard players set @s mtn.time 0
execute if score @s mtn.time matches 0 run function mtach:progress/forge_complete
