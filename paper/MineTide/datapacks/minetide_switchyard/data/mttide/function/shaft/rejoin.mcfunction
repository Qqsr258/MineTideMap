function mttide:shaft/dual/pause
execute unless entity @s[tag=mt_tide] run return 0
execute unless score @s mt.danchor matches 0..5 run return run function mttide:shaft/dual/migrate
execute unless entity @s[tag=mt.dual_return] run scoreboard players add #returns mt.dseg 1
tag @s add mt.dual_return
scoreboard players set @s mt.dcode 0
scoreboard players set @s mt.dgate 0
scoreboard players set @s mt.dleft 0
scoreboard players set @s mt.dmiss 0
