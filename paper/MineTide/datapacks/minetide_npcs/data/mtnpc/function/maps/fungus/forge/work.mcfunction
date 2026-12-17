scoreboard players set @s mtn.rate 1
execute if score @s mtn.job matches 1 if dimension minecraft:overworld positioned 49.5 77 140.5 if entity @s[distance=..6,gamemode=!spectator] run scoreboard players set @s mtn.rate 2
execute if score @s mtn.job matches 2 if dimension minecraft:overworld positioned 111.5 77 140.5 if entity @s[distance=..6,gamemode=!spectator] run scoreboard players set @s mtn.rate 2
execute if score @s mtn.job matches 1 if score #north mtn.smith_boost matches 1 if entity @s[team=mt_north] run scoreboard players set @s mtn.rate 4
execute if score @s mtn.job matches 2 if score #east mtn.smith_boost matches 1 if entity @s[team=mt_east] run scoreboard players set @s mtn.rate 4
scoreboard players operation @s mtn.time -= @s mtn.rate
execute if score @s mtn.time matches ..-1 run scoreboard players set @s mtn.time 0
execute if score @s mtn.time matches 0 run function mtach:progress/forge_complete
