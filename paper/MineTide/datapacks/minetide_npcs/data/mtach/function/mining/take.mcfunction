$execute store result score #owned_before mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,minecraft:custom_data~{mtach_miner:{owner:$(owner),round:$(round)}}] 0
$execute store result score #delivery_before mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,minecraft:custom_data~{mtach_delivery:{owner:$(owner),round:$(round),team:"$(team)"}}] 0
execute unless entity @s[tag=mtach.done.precious_cargo] run advancement grant @s only mtach:cargo/bank_before
advancement revoke @s only mtach:cargo/bank_before
$execute store result score #moved mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,!minecraft:custom_data|minecraft:custom_data~{mtach_miner:{}}|minecraft:custom_data~{mtach_delivery:{}}|minecraft:custom_data~{mtach_cargo:{}}] $(count)
execute unless entity @s[tag=mtach.done.precious_cargo] run advancement grant @s only mtach:cargo/bank_after
advancement revoke @s only mtach:cargo/bank_after
execute if score #delivery_before mtn.sys matches 1.. run function mtach:delivery/check with storage mtnpc:vault batch
execute unless score #owned_before mtn.sys matches 1.. run return 0
$execute store result score #owned_after mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,minecraft:custom_data~{mtach_miner:{owner:$(owner),round:$(round)}}] 0
scoreboard players operation #owned_before mtn.sys -= #owned_after mtn.sys
# Credit the original miner only for marked units actually removed by this bank.
execute if score #owned_before mtn.sys matches 1.. run function mtach:bank/haul
scoreboard players operation @s mtach.hauled += #owned_before mtn.sys
scoreboard players operation @s mt.best_ore > @s mtach.hauled
execute if score @s mtach.hauled matches 20.. run tag @s add mtach.earn.crazy_miner
