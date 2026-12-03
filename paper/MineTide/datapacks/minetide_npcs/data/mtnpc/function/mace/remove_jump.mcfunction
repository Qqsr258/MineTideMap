data remove storage mtnpc:mace item.components."minecraft:custom_data".mt_mace_leap
data remove storage mtnpc:mace item.components."minecraft:enchantments".levels."mtnpc:mace_leap"
execute if data storage mtnpc:mace item.components."minecraft:consumable"{on_consume_effects:[{type:"minecraft:apply_effects",effects:[{id:"minecraft:jump_boost"}]}]} run data remove storage mtnpc:mace item.components."minecraft:consumable"
execute if data storage mtnpc:mace item.components."minecraft:use_remainder"{id:"minecraft:mace"} run data remove storage mtnpc:mace item.components."minecraft:use_remainder"
execute if data storage mtnpc:mace item.components."minecraft:use_cooldown"{cooldown_group:"mtnpc:mace_leap"} run data remove storage mtnpc:mace item.components."minecraft:use_cooldown"
