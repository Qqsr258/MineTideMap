scoreboard players operation @s mtg.away_seen = #elapsed mtg.match
tag @s add mtg.intruder
effect give @s minecraft:blindness 2 0 true
execute unless predicate mtgame:recovery/wither_iii run effect give @s minecraft:wither 1 2 true
