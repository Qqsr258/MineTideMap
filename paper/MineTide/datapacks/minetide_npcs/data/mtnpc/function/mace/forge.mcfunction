data modify storage mtnpc:mace args set value {slot:"weapon.mainhand"}
data modify storage mtnpc:mace args.item set from entity @s HandItems[0]
data remove storage mtnpc:mace args.item.Slot
return run function mtnpc:mace/prepare
