tag @s remove mtg.intruder
execute unless score @s mtg.burden matches 4 if predicate mtgame:recovery/short_blindness unless data entity @s active_effects[{id:"minecraft:blindness"}].hidden_effect run effect clear @s minecraft:blindness
execute if predicate mtgame:recovery/short_wither unless data entity @s active_effects[{id:"minecraft:wither"}].hidden_effect run effect clear @s minecraft:wither
