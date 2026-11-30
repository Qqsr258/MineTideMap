data modify storage mtnpc:mace args set value {slot:"hotbar.8"}
data modify storage mtnpc:mace args.item set from entity @s Inventory[{Slot:8b}]
data remove storage mtnpc:mace args.item.Slot
return run function mtnpc:mace/prepare
