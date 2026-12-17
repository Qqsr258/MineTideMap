execute if score @s mtg.burden matches 2..3 run effect give @s minecraft:weakness 3 0 true
execute if score @s mtg.burden matches 3 unless predicate mtgame:burden/external_slow run effect give @s minecraft:slowness 3 0 true
execute if score @s mtg.burden matches 4 run effect give @s minecraft:weakness 3 1 true
execute if score @s mtg.burden matches 4 unless predicate mtgame:burden/external_slow run effect give @s minecraft:slowness 3 1 true
execute if score @s mtg.burden matches 4 run effect give @s minecraft:blindness 3 0 true
