execute if function mtnpc:items/empty run return 1
execute unless data storage mtnpc:templates entries.reflect_scute summon minecraft:armor_stand run function mtnpc:items/model_reflect_scute
data modify storage mtnpc:txn prototype set from storage mtnpc:templates entries.reflect_scute
data modify storage mtnpc:txn bag set from entity @s Inventory
scoreboard players set #quantity mtn.sys 1
scoreboard players set #room mtn.sys 0
execute store result score #fits mtn.sys run function mtnpc:items/scan
data remove storage mtnpc:txn bag
data remove storage mtnpc:txn sample
data remove storage mtnpc:txn prototype
return run scoreboard players get #fits mtn.sys
