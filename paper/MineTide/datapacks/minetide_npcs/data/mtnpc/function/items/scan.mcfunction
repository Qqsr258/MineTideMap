execute unless data storage mtnpc:txn bag[0] run return 0
execute store result score #slot mtn.sys run data get storage mtnpc:txn bag[0].Slot
execute if score #slot mtn.sys matches 0..35 run function mtnpc:items/capacity
execute if score #slot mtn.sys matches -106 run function mtnpc:items/capacity
execute if score #room mtn.sys >= #quantity mtn.sys run return 1
data remove storage mtnpc:txn bag[0]
return run function mtnpc:items/scan
