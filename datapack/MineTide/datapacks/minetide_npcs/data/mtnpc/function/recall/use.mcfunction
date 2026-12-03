scoreboard players reset @s mtn.rc_click
execute if items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{mt_blink:1b}] run return 0
execute unless items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{mt_recall:1b}] unless items entity @s weapon.offhand minecraft:carrot_on_a_stick[minecraft:custom_data~{mt_recall:1b}] run return 0
execute unless function mtnpc:recall/eligible run return 0
execute unless score @s mtn.recall_use matches 1.. unless score @s mtn.recall matches 1.. run function mtnpc:recall/start
scoreboard players set @s mtn.recall_use 7
