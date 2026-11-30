execute store success score #mace_ready mtn.sys if data storage mtnpc:mace args.item.components."minecraft:consumable"
data modify storage mtnpc:mace args.old set from storage mtnpc:mace args.item.components."minecraft:use_remainder"
data remove storage mtnpc:mace args.item.components."minecraft:use_remainder"
data remove storage mtnpc:mace args.item.components."minecraft:consumable"
data modify storage mtnpc:mace args.before set from storage mtnpc:mace args.item
data modify storage mtnpc:mace args.item.components."minecraft:use_cooldown" set value {seconds:30.0f,cooldown_group:"mtnpc:mace_leap"}
data modify storage mtnpc:mace args.item.components."minecraft:enchantments".levels."mtnpc:mace_leap" set value 1
data remove storage mtnpc:mace args.item.components."!minecraft:enchantments"
data remove storage mtnpc:mace args.item.components."!minecraft:use_cooldown"
data remove storage mtnpc:mace args.item.components."!minecraft:use_remainder"
data remove storage mtnpc:mace args.item.components."!minecraft:consumable"
execute store success score #mace_fixed mtn.sys run data modify storage mtnpc:mace args.before set from storage mtnpc:mace args.item
data modify storage mtnpc:mace args.item.count set value 1
execute store success score #mace_changed mtn.sys run data modify storage mtnpc:mace args.old set from storage mtnpc:mace args.item
execute if score #mace_ready mtn.sys matches 1 if score #mace_changed mtn.sys matches 0 if score #mace_fixed mtn.sys matches 0 run return 1
return run function mtnpc:mace/arm with storage mtnpc:mace args
