data modify storage mtnpc:txn sample set from storage mtnpc:txn bag[0]
execute store result score #used mtn.sys run data get storage mtnpc:txn sample.count
data remove storage mtnpc:txn sample.Slot
data remove storage mtnpc:txn sample.count
execute store success score #different mtn.sys run data modify storage mtnpc:txn sample set from storage mtnpc:txn prototype
execute if score #different mtn.sys matches 0 run scoreboard players add #room mtn.sys 64
execute if score #different mtn.sys matches 0 run scoreboard players operation #room mtn.sys -= #used mtn.sys
