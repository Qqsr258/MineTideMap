scoreboard players set #has_nv mtg.match 0
execute if data entity @s active_effects[{id:"minecraft:night_vision"}] run scoreboard players set #has_nv mtg.match 1
execute if score #has_nv mtg.match matches 1 run effect clear @s minecraft:night_vision
execute if score #has_nv mtg.match matches 1 run title @s actionbar {"text":"已关闭夜视，恢复真实光照预览","color":"gray"}
execute if score #has_nv mtg.match matches 0 run effect give @s minecraft:night_vision infinite 0 true
execute if score #has_nv mtg.match matches 0 run title @s actionbar {"text":"已开启夜视辅助照明","color":"light_purple"}
