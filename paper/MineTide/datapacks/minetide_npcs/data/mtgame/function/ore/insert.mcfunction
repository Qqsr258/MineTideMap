$scoreboard players set #ore_amount mt.ore $(count)
execute if data storage mtgame:ore delivery{id:"minecraft:diamond"} run function mtach:journal/diamond
execute if data storage mtgame:ore delivery{id:"minecraft:emerald"} run function mtach:journal/emerald
$execute store result score #before mt.ore run clear @s $(id) 0
$loot give @s loot {pools:[{rolls:1,entries:[{type:"minecraft:item",name:"$(id)",functions:[{function:"minecraft:set_count",count:$(count)},{function:"minecraft:copy_custom_data",source:{type:"minecraft:storage",source:"mtgame:ore"},ops:[{source:'delivery.components."minecraft:custom_data".mtach_miner',target:"mtach_miner",op:"replace"}]}]}]}]}
$execute store result score #after mt.ore run clear @s $(id) 0
scoreboard players operation #after mt.ore -= #before mt.ore
scoreboard players operation #excess mt.ore -= #after mt.ore
