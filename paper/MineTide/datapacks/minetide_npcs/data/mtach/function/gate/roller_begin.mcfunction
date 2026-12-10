data modify storage mtach:gate roller.owner set from entity @s UUID
scoreboard players operation #roller_round mtg.sys = #round mtg.match
scoreboard players set #roller_crushed mtg.sys 0
scoreboard players set #roller_side mtg.sys 0
execute if entity @s[team=mt_north] run scoreboard players set #roller_side mtg.sys 1
execute if entity @s[team=mt_east] run scoreboard players set #roller_side mtg.sys 2
scoreboard players set #roller_remote mtg.sys 0
execute if score #wind_far mtg.sys matches 1 run scoreboard players set #roller_remote mtg.sys 1
