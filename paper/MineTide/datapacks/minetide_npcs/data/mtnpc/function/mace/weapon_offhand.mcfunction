data modify storage mtnpc:mace args set value {slot:"weapon.offhand"}
data modify storage mtnpc:mace args.item set from entity @s Inventory[{Slot:-106b}]
data remove storage mtnpc:mace args.item.Slot
return run function mtnpc:mace/prepare
