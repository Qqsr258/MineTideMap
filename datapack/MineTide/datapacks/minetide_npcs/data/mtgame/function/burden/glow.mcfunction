execute store result score #glow mtg.burden run data get entity @s active_effects[{id:"minecraft:glowing"}].duration
execute unless score #glow mtg.burden matches 0..20 run tag @s remove mtg.glow_owned
execute if score #glow mtg.burden matches 0 run tag @s add mtg.glow_owned
execute if entity @s[tag=mtg.glow_owned] if score #glow mtg.burden matches 0..1 run effect give @s minecraft:glowing 1 0 true
