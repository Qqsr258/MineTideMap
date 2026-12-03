function mtgame:burden/clear
execute if entity @s[tag=mtg.intruder] run function mtgame:recovery/leave_enemy
execute if entity @s[tag=mtn.perk_vitality] run function mtnpc:perks/vitality
effect clear @s
tag @s add mtg.settled
