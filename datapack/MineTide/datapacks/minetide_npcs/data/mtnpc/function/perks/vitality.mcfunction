execute if score #match mtn.sys matches 1 if score #north mtn.vitality matches 1 if score @s mtg.round = #round mtg.match if entity @s[tag=mtg.kitted,team=mt_north,gamemode=!spectator] run return run function mtnpc:perks/grant_vitality
execute if score #match mtn.sys matches 1 if score #east mtn.vitality matches 1 if score @s mtg.round = #round mtg.match if entity @s[tag=mtg.kitted,team=mt_east,gamemode=!spectator] run return run function mtnpc:perks/grant_vitality
execute if entity @s[tag=mtn.perk_vitality] run attribute @s minecraft:max_health modifier remove mtnpc:team_vitality
tag @s remove mtn.perk_vitality
