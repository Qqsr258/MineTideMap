function mttide:spawn/setup
scoreboard players operation @s mt.squad = #vsquad mt.wave
tag @s add mt.dual_east
team join mt_wave_path @s
scoreboard players add #east mt.wave 1
function mttide:shaft/patrol/out_e
