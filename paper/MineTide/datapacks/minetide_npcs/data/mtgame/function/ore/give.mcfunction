$scoreboard players set #excess mt.ore $(count)
$execute as @a[tag=mtg.kitted,nbt={UUID:$(owner)},limit=1] run function mtgame:ore/insert with storage mtgame:ore delivery
execute if score #excess mt.ore matches 0 run return run kill @s
$data modify entity @s Owner set value $(owner)
data remove entity @s Item.components."minecraft:custom_data"
execute if data storage mtgame:ore delivery.components."minecraft:custom_data".mtach_miner run data modify entity @s Item.components."minecraft:custom_data".mtach_miner set from storage mtgame:ore delivery.components."minecraft:custom_data".mtach_miner
execute store result entity @s Item.count int 1 run scoreboard players get #excess mt.ore
data merge entity @s {PickupDelay:0s,Motion:[0.0d,0.0d,0.0d]}
$teleport @s @a[tag=mtg.kitted,nbt={UUID:$(owner)},limit=1]
