data remove storage mtnpc:mace item
$data modify storage mtnpc:mace item set from entity @s Inventory[{Slot:$(index)b}]
execute unless function mtnpc:mace/convert run return 0
data remove storage mtnpc:mace item.Slot
kill @e[type=minecraft:item_display,tag=mtn.mace_stage,distance=..0.1,limit=1]
summon minecraft:item_display ~ ~ ~ {Tags:["mtn.mace_stage"]}
data modify entity @e[type=minecraft:item_display,tag=mtn.mace_stage,distance=..0.1,limit=1] item set from storage mtnpc:mace item
$execute if items entity @e[type=minecraft:item_display,tag=mtn.mace_stage,distance=..0.1,limit=1] contents minecraft:mace run item replace entity @s $(slot) from entity @e[type=minecraft:item_display,tag=mtn.mace_stage,distance=..0.1,limit=1] contents
kill @e[type=minecraft:item_display,tag=mtn.mace_stage,distance=..0.1,limit=1]
data remove storage mtnpc:mace item
