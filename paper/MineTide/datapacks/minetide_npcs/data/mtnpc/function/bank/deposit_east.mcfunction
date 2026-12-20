execute unless score #phase mtg.match matches 1 run return 0
execute unless entity @s[tag=mtg.kitted,team=mt_east] run return 0
execute unless score @s mtg.round = #round mtg.match run return 0
scoreboard players set #wire mtn.sys 0
scoreboard players set #deposited mtn.sys 0
execute if items entity @s inventory.* #mtach:resources run function mtach:journal/before
execute unless items entity @s inventory.* #mtach:resources if items entity @s hotbar.* #mtach:resources run function mtach:journal/before
execute store result score #carried mtn.sys run clear @s minecraft:iron_ingot[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #east mtn.iron matches ..2147483646 run function mtnpc:bank/east_iron_ingot
execute store result score #carried mtn.sys run clear @s minecraft:raw_iron[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #east mtn.iron matches ..2147483646 run function mtnpc:bank/east_raw_iron
execute store result score #carried mtn.sys run clear @s minecraft:gold_ingot[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #east mtn.gold matches ..2147483646 run function mtnpc:bank/east_gold_ingot
execute store result score #carried mtn.sys run clear @s minecraft:raw_gold[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #east mtn.gold matches ..2147483646 run function mtnpc:bank/east_raw_gold
execute store result score #carried mtn.sys run clear @s minecraft:diamond[!minecraft:custom_name,!minecraft:custom_data] 0
execute if score #carried mtn.sys matches 1.. if score #east mtn.diamond matches ..2147483646 run function mtnpc:bank/east_diamond
execute store result score #carried mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,!minecraft:custom_data|minecraft:custom_data~{mtach_miner:{}}|minecraft:custom_data~{mtach_delivery:{}}|minecraft:custom_data~{mtach_cargo:{}}] 0
execute if score #carried mtn.sys matches 1.. if score #east mtn.emerald matches ..2147483646 run function mtnpc:bank/east_emerald
execute if score #deposited mtn.sys matches 1.. run tellraw @s [{"translate":"minetide.text.d44cb8819fec","fallback":"已存入橙队仓库 ","color":"aqua"},{"score":{"name":"#deposited","objective":"mtn.sys"}},{"translate":"minetide.text.9210bcde7f20","fallback":" 份矿物。"}]
execute if score #deposited mtn.sys matches 1.. run function mtach:journal/after
execute if score #deposited mtn.sys matches 1.. run function mtgame:match/check_goal
execute if score #wire mtn.sys matches 1 if score #phase mtg.match matches 2 if score #winner mtg.match matches 2 run tag @s add mtach.earn.down_to_the_wire
