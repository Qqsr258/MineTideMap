scoreboard players set @s mtg.away 0
execute unless entity @s[tag=mtg.intruder] run return 0
tag @s remove mtg.intruder
execute unless score @s mtg.burden matches 4 if predicate mtgame:recovery/short_blindness unless data entity @s active_effects[{id:"minecraft:blindness"}].hidden_effect run effect clear @s minecraft:blindness
