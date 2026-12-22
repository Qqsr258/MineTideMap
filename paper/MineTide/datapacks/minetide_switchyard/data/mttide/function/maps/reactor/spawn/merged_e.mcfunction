function mttide:spawn/setup
effect give @s minecraft:fire_resistance infinite 0 true
scoreboard players operation @s mt.squad = #vsquad mt.wave
scoreboard players set @s mt.mode 4
team join mt_wave_path @s
scoreboard players add #east mt.wave 1
