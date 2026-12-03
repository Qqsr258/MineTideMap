scoreboard players set #bl_blocked mtn.sys 1
execute if loaded ~ ~ ~ summon minecraft:interaction run function mtnpc:blink/probe
execute if score #bl_blocked mtn.sys matches 1 run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.6 0.8
execute store success score #bl_tp mtn.sys run teleport @s ~ ~ ~
execute if score #bl_tp mtn.sys matches 1 run clear @s minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{mt_blink:1b}] 1
