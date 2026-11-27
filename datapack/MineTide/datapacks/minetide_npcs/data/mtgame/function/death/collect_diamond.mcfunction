data modify storage mtgame:death stacks set value []
data modify storage mtgame:death stacks append from entity @s Inventory[{id:"minecraft:diamond"}]
data modify storage mtgame:death stacks append from entity @s Inventory[{id:"minecraft:diamond_ore"}]
data modify storage mtgame:death stacks append from entity @s Inventory[{id:"minecraft:deepslate_diamond_ore"}]
execute unless data storage mtgame:death stacks[0] run return 0
data modify storage mtgame:death counts set from storage mtgame:death stacks
scoreboard players set #drop mtg.match 0
function mtgame:death/total
scoreboard players operation #drop mtg.match /= #two mtg.match
execute if score #drop mtg.match matches 1.. run function mtgame:death/split
