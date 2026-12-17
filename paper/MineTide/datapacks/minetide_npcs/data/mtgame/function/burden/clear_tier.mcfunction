execute if score @s mtg.burden matches 2.. run effect clear @s minecraft:weakness
execute if score @s mtg.burden matches 3.. unless predicate mtgame:burden/external_slow run effect clear @s minecraft:slowness
execute if score @s mtg.burden matches 4 if predicate mtgame:recovery/overload_blindness unless data entity @s active_effects[{id:"minecraft:blindness"}].hidden_effect run effect clear @s minecraft:blindness
