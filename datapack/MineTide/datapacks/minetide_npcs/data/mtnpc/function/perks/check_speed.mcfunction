execute if score #match mtn.sys matches 1 if entity @s[tag=mtg.kitted,team=mt_north,gamemode=!spectator] if score #north mtn.speed matches 1 run return 1
execute if score #match mtn.sys matches 1 if entity @s[tag=mtg.kitted,team=mt_east,gamemode=!spectator] if score #east mtn.speed matches 1 run return 1
execute if predicate mtnpc:perks/short_speed run effect clear @s minecraft:speed
tag @s remove mtn.perk_speed
