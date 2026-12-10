execute unless score @s mtg.away_seen = #home_prev mtg.match run scoreboard players set @s mtg.away 0
execute if score @s mtg.away matches 0 if entity @s[tag=mtg.intruder] run function mtgame:recovery/leave_enemy
scoreboard players operation @s mtg.away_seen = #elapsed mtg.match
execute unless score @s mtg.away matches 80.. run scoreboard players add @s mtg.away 1
execute unless score @s mtg.away matches 80.. run return 0
execute if entity @s[tag=mtg.intruder] unless predicate mtgame:recovery/short_blindness run tag @s remove mtg.intruder
execute unless entity @s[tag=mtg.intruder] if data entity @s active_effects[{id:"minecraft:blindness"}] run return 0
tag @s add mtg.intruder
effect give @s minecraft:blindness 2 0 true
