function mttide:spawn/setup
scoreboard players operation @s mt.squad = #vsquad mt.wave
tag @s add mt.dual_west
team join mt_wave_path @s
scoreboard players add #west mt.wave 1
scoreboard players operation @s mt.track = #family mt.wave
scoreboard players add @s mt.track 0
scoreboard players set @s mt.dseg 0
function mttide:shaft/dual/advance
