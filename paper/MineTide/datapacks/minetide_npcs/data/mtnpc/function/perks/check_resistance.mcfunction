execute if score #match mtn.sys matches 1 if entity @s[tag=mtg.kitted,team=mt_north,gamemode=!spectator] if score #north mtn.resistance matches 1 run return 1
execute if score #match mtn.sys matches 1 if entity @s[tag=mtg.kitted,team=mt_east,gamemode=!spectator] if score #east mtn.resistance matches 1 run return 1
execute if predicate mtnpc:perks/short_resistance run effect clear @s minecraft:resistance
tag @s remove mtn.perk_resistance
