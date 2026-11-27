scoreboard players set #present mtn.sys 0
execute as @a[scores={mtn.job=1}] if score @s mtn.id = #north_owner mtn.sys at @s run function mtnpc:forge/refresh_north
execute unless score #present mtn.sys matches 1 run function mtnpc:forge/release_north
