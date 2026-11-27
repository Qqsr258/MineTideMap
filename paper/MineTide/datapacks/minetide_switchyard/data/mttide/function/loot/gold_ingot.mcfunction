execute unless entity @s[type=minecraft:player] run return run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:gold_ingot",count:1},Health:5s}
execute store result score #given mt.vec run loot give @s loot {pools:[{rolls:1,entries:[{type:"minecraft:item",name:"minecraft:gold_ingot"}]}]}
execute if score #given mt.vec matches 1 run return 1
data modify storage mttide:loot delivery.owner set from entity @s UUID
function mttide:loot/overflow_gold_ingot with storage mttide:loot delivery
data remove storage mttide:loot delivery
