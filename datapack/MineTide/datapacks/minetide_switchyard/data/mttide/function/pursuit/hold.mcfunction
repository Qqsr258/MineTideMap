execute unless score @s mt.mode matches 1 run function mttide:lock/release
scoreboard players set @s mt.mode 1
scoreboard players set @s mt.lost 1
function mttide:pursuit/retry_slot
function mttide:pursuit/rest
