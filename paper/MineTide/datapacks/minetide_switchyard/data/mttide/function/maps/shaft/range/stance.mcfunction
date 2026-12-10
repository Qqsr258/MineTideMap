execute if predicate mttide:in_team_base run return 0
execute if block ~ ~ ~ #minecraft:stairs[half=bottom] if block ~ ~-0.5 ~ #minecraft:stairs[half=bottom] positioned ~ ~1 ~ run return run function mttide:range/body
execute if block ~ ~ ~ #minecraft:slabs[type=bottom] if block ~ ~-0.5 ~ #minecraft:slabs[type=bottom] positioned ~ ~1 ~ run return run function mttide:range/body
execute unless block ~ ~-1 ~ #mttide:maps/shaft/field/ground run return 0
return run function mttide:range/body
