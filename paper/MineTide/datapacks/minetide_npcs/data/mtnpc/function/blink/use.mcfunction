scoreboard players reset @s mtn.bl_click
execute unless items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{mt_blink:1b}] unless items entity @s weapon.offhand minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{mt_blink:1b}] run return 0
execute if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{mt_recall:1b}] run return 0
execute unless function mtnpc:recall/eligible run return 0
execute unless score @s mtn.bl_repeat matches 1.. unless score @s mtn.bl_due matches 0.. run function mtnpc:blink/start
scoreboard players set @s mtn.bl_repeat 7
