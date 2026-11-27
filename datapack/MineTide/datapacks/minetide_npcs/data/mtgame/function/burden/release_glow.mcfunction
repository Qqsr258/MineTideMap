execute unless entity @s[tag=mtg.glow_owned] run return 0
tag @s remove mtg.glow_owned
execute store result score #glow mtg.burden run data get entity @s active_effects[{id:"minecraft:glowing"}].duration
execute unless score #glow mtg.burden matches 1..20 run return 0
execute store result score #amp mtg.burden run data get entity @s active_effects[{id:"minecraft:glowing"}].amplifier
execute if score #amp mtg.burden matches 0 if data entity @s active_effects[{id:"minecraft:glowing",show_particles:0b}] unless data entity @s active_effects[{id:"minecraft:glowing"}].hidden_effect run effect clear @s minecraft:glowing
