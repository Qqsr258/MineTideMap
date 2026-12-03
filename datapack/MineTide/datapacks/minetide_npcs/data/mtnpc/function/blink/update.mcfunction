execute if score @s mtn.bl_left matches 1.. run return run scoreboard players reset @s mtn.bl_due
execute unless function mtnpc:recall/eligible run return run scoreboard players reset @s mtn.bl_due
execute if score @s mtn.bl_due > #elapsed mtg.match run return 0
execute if score @s mtn.bl_due < #elapsed mtg.match run return run scoreboard players reset @s mtn.bl_due
scoreboard players reset @s mtn.bl_due
execute store result score #bl_items mtn.sys run clear @s minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{mt_blink:1b}] 0
execute if score #bl_items mtn.sys matches 1.. anchored feet rotated ~ 0 positioned ^ ^ ^3 run function mtnpc:blink/land
