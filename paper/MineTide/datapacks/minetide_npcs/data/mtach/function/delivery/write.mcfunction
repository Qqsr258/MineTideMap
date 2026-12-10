execute store result score #delivery_keys mtn.sys run data get storage mtach:delivery slot.payload
$execute if score #delivery_keys mtn.sys matches 0 run return run item modify entity @s $(slot) {function:"minecraft:set_components",components:{"!minecraft:custom_data":{}}}
$data modify storage mtach:delivery slot.target set value "$(slot)"
data modify storage mtach:delivery slot.receipt set from storage mtach:delivery slot.payload.mtach_delivery
execute if data storage mtach:delivery slot.receipt run return run function mtach:delivery/merge with storage mtach:delivery slot
function mtach:delivery/write_data with storage mtach:delivery slot
