scoreboard players add @s mtach.haul_total 0
scoreboard players operation @s mtach.haul_total += #owned_before mtn.sys
execute if score @s mtach.haul_total matches ..-1 run scoreboard players set @s mtach.haul_total 2147483647
function mtach:progress/haul
