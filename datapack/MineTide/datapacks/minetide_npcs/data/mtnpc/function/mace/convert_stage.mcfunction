data modify storage mtnpc:mace item set from entity @s HandItems[0]
execute if function mtnpc:mace/convert run data modify entity @s HandItems[0] set from storage mtnpc:mace item
data remove storage mtnpc:mace item
