execute if function mtach:player/ensure_round run return run function mtach:mining/take_eligible
$execute store result score #moved mtn.sys run clear @s minecraft:emerald[!minecraft:custom_name,!minecraft:custom_data|minecraft:custom_data~{mtach_miner:{}}|minecraft:custom_data~{mtach_delivery:{}}|minecraft:custom_data~{mtach_cargo:{}}] $(count)
