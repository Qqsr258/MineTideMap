execute at @s if predicate mttide:in_team_base run return 0
execute unless entity @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] run return 0
execute as @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1] run function mtchase:damage_tier
function mttide:maps/classic/combat/apply_contact with storage mtchase:q damage
