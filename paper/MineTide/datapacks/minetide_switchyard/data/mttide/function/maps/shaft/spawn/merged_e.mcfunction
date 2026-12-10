function mttide:spawn/setup
scoreboard players operation @s mt.squad = #vsquad mt.wave
tag @s add mt.dual_east
team join mt_wave_path @s
scoreboard players add #east mt.wave 1
scoreboard players operation @s mt.track = #family mt.wave
scoreboard players add @s mt.track 1
scoreboard players set @s mt.dseg 0
function mttide:shaft/dual/advance
