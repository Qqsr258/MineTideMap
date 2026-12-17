function mttide:spawn/setup
scoreboard players operation @s mt.squad = #vsquad mt.wave
tag @s add mt.dual_west
team join mt_wave_path @s
scoreboard players add #west mt.wave 1
function mttide:shaft/patrol/out_w
