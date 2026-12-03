execute if score #east mtn.strength matches 1 run effect give @s minecraft:strength 1 1 true
execute unless score #east mtn.strength matches 1 run effect give @s minecraft:strength 1 0 true
execute if score #east mtn.resistance matches 1 run effect give @s minecraft:resistance 1 1 true
execute unless score #east mtn.resistance matches 1 run effect give @s minecraft:resistance 1 0 true
function mtgame:recovery/stay
