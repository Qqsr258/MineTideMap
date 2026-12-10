execute if data storage mtach:delivery slot{Slot:-106b} run return run function mtach:delivery/write_data with storage mtach:delivery slot
execute store result score #delivery_slot mtn.sys run data get storage mtach:delivery slot.Slot
execute unless score #delivery_slot mtn.sys matches 0..35 run return run function mtach:delivery/write_data with storage mtach:delivery slot
# Only compact when another carrier-bound stack exists. Vanilla then merges wholly identical components, respecting stack limits.
$execute store result score #existing_delivery mtn.sys run clear @s minecraft:emerald[minecraft:custom_data~{mtach_delivery:$(receipt)}] 0
execute unless score #existing_delivery mtn.sys matches 1.. run return run function mtach:delivery/write_data with storage mtach:delivery slot
data modify storage mtach:delivery slot.components."minecraft:custom_data" set from storage mtach:delivery slot.payload
function mtach:delivery/insert with storage mtach:delivery slot
