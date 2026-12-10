data modify storage mtguard:run event.owner set from storage mtgame:ore delivery.owner
data modify storage mtguard:run event.limit set from entity @s Item.components."minecraft:custom_data".mtguard.limit
data modify storage mtguard:run event.post set from entity @s Item.components."minecraft:custom_data".mtguard.post
function mtguard:mined with storage mtguard:run event
