team join mt_wave_path @s
execute if score @s mt.from matches 1 run tag @s add mt.dual_east
execute unless score @s mt.from matches 1 run tag @s add mt.dual_west
execute if entity @s[tag=mt.dual_east] run scoreboard players set @s mt.danchor 5
execute unless entity @s[tag=mt.dual_east] run scoreboard players set @s mt.danchor 2
return run function mttide:shaft/rejoin
