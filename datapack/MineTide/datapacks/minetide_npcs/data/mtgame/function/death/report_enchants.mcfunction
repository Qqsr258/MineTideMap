execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:protection"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:protection"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.protection"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:sharpness"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:sharpness"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.sharpness"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:efficiency"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:efficiency"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.efficiency"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:fortune"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:fortune"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.fortune"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:power"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:power"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.power"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:quick_charge"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:quick_charge"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.quick_charge"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:wind_burst"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:wind_burst"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.wind_burst"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:sweeping_edge"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:sweeping_edge"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.sweeping_edge"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
execute store result score #old_lv mtg.match run data get storage mtgame:gear_risk risk.levels."minecraft:feather_falling"
execute store result score #new_lv mtg.match run data get storage mtgame:gear_risk risk.item.components."minecraft:enchantments".levels."minecraft:feather_falling"
execute unless score #old_lv mtg.match = #new_lv mtg.match run tellraw @s [{"text":"  "},{"translate":"enchantment.minecraft.feather_falling"},{"text":" "},{"score":{"name":"#old_lv","objective":"mtg.match"}},{"text":" → "},{"score":{"name":"#new_lv","objective":"mtg.match"}}]
