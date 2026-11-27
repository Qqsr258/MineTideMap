particle minecraft:sonic_boom ~ ~ ~ 0 0 0 0 1 normal
scoreboard players add #beam mtn.sys 1
execute if score #beam mtn.sys matches ..14 unless entity @s[distance=..2.4] positioned ^ ^ ^1.5 run function mtnpc:watch/beam
