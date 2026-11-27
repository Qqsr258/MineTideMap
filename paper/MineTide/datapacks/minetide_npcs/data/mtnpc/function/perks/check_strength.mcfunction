execute if score #match mtn.sys matches 1 if entity @s[tag=mtg.kitted,team=mt_north,gamemode=!spectator] if score #north mtn.strength matches 1 run return 1
execute if score #match mtn.sys matches 1 if entity @s[tag=mtg.kitted,team=mt_east,gamemode=!spectator] if score #east mtn.strength matches 1 run return 1
execute if predicate mtnpc:perks/short_strength run effect clear @s minecraft:strength
tag @s remove mtn.perk_strength
