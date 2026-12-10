data modify storage mtach:delivery slot set from storage mtach:delivery pending[-1]
data remove storage mtach:delivery pending[-1]
data modify storage mtach:delivery slot.payload set from storage mtach:delivery slot.components."minecraft:custom_data"
data modify storage mtach:delivery source set from storage mtach:delivery slot.payload.mtach_delivery
data remove storage mtach:delivery slot.payload.mtach_delivery
execute if score #can_rescue mtn.sys matches 1 if data storage mtach:delivery player.team run function mtach:delivery/bind with storage mtach:delivery player
function mtach:delivery/slot with storage mtach:delivery slot
execute if data storage mtach:delivery pending[-1] run function mtach:delivery/next
