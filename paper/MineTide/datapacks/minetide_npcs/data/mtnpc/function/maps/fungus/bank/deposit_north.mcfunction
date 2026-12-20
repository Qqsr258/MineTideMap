execute unless score #phase mtg.match matches 1 run return 0
execute unless entity @s[tag=mtg.kitted,team=mt_north] run return 0
execute unless score @s mtg.round = #round mtg.match run return 0
scoreboard players set #wire mtn.sys 0
scoreboard players set #deposited mtn.sys 0
execute if items entity @s inventory.* #mtach:resources run function mtach:journal/before
execute unless items entity @s inventory.* #mtach:resources if items entity @s hotbar.* #mtach:resources run function mtach:journal/before
execute store result score #carried mtn.sys run clear @s minecraft:iron_ingot[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #north mtn.iron matches ..2147483646 run function mtnpc:bank/north_iron_ingot
execute store result score #carried mtn.sys run clear @s minecraft:raw_iron[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #north mtn.iron matches ..2147483646 run function mtnpc:bank/north_raw_iron
execute store result score #carried mtn.sys run clear @s minecraft:gold_ingot[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #north mtn.gold matches ..2147483646 run function mtnpc:bank/north_gold_ingot
execute store result score #carried mtn.sys run clear @s minecraft:raw_gold[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #north mtn.gold matches ..2147483646 run function mtnpc:bank/north_raw_gold
execute store result score #carried mtn.sys run clear @s minecraft:diamond[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #north mtn.diamond matches ..2147483646 run function mtnpc:bank/north_diamond
execute store result score #carried mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,!minecraft:custom_data|minecraft:custom_data~{mtach_miner:{}}|minecraft:custom_data~{mtach_delivery:{}}|minecraft:custom_data~{mtach_cargo:{}}] 0
execute if score #carried mtn.sys matches 1.. if score #north mtn.emerald matches ..2147483646 run function mtnpc:bank/north_emerald
execute if score #deposited mtn.sys matches 1.. run tellraw @s [{"translate":"minetide.shaft.variant.text.f3cdfa6a6bc9","fallback":"已存入青队仓库 ","color":"aqua"},{"score":{"name":"#deposited","objective":"mtn.sys"}},{"translate":"minetide.text.9210bcde7f20","fallback":" 份矿物。"}]
execute if score #deposited mtn.sys matches 1.. run function mtach:journal/after
execute if score #deposited mtn.sys matches 1.. run function mtgame:match/check_goal
execute if score #wire mtn.sys matches 1 if score #phase mtg.match matches 2 if score #winner mtg.match matches 1 run tag @s add mtach.earn.down_to_the_wire
