function mtgame:burden/clear
execute if entity @s[tag=mtg.asym] run attribute @s minecraft:max_health modifier remove mtgame:asym_vitality
tag @s remove mtg.asym
execute if entity @s[tag=mtg.intruder] run function mtgame:recovery/leave_enemy
execute if entity @s[tag=mtn.perk_vitality] run function mtnpc:perks/vitality
effect clear @s
tag @s add mtg.settled
