data modify storage mtgame:ore delivery set from entity @s Item
data modify storage mtgame:ore delivery.owner set from entity @s Item.components."minecraft:custom_data".mtg_ore.owner
execute if data entity @s Item.components."minecraft:custom_data".mtguard.post run function mtguard:notify
function mtgame:ore/give with storage mtgame:ore delivery
data remove storage mtgame:ore delivery
