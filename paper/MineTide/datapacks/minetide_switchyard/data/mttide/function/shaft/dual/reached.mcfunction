scoreboard players remove #returns mt.dseg 1
tag @s remove mt.dual_return
execute unless entity @s[tag=mt.walk] run scoreboard players add #walkers mt.dseg 1
tag @s add mt.walk
scoreboard players set @s mt.dmiss 0
execute if entity @s[tag=mt.dual_east] run scoreboard players set @s mt.track 1
execute unless entity @s[tag=mt.dual_east] run scoreboard players set @s mt.track 0
execute if score @s mt.track matches 0 if score @s mt.danchor matches 0 run return run function mttide:shaft/dual/run/0/46
execute if score @s mt.track matches 0 if score @s mt.danchor matches 1 run return run function mttide:mob/arrive
execute if score @s mt.track matches 0 if score @s mt.danchor matches 2 run return run function mttide:shaft/dual/run/0/21
execute if score @s mt.track matches 0 if score @s mt.danchor matches 3 run return run function mttide:shaft/dual/run/0/22
execute if score @s mt.track matches 0 if score @s mt.danchor matches 4 run return run function mttide:shaft/dual/run/0/23
execute if score @s mt.track matches 0 if score @s mt.danchor matches 5 run return run function mttide:shaft/dual/run/0/24
execute if score @s mt.track matches 1 if score @s mt.danchor matches 0 run return run function mttide:shaft/dual/run/1/1
execute if score @s mt.track matches 1 if score @s mt.danchor matches 1 run return run function mttide:shaft/dual/run/1/0
execute if score @s mt.track matches 1 if score @s mt.danchor matches 2 run return run function mttide:shaft/dual/run/1/26
execute if score @s mt.track matches 1 if score @s mt.danchor matches 3 run return run function mttide:shaft/dual/run/1/25
execute if score @s mt.track matches 1 if score @s mt.danchor matches 4 run return run function mttide:shaft/dual/run/1/24
execute if score @s mt.track matches 1 if score @s mt.danchor matches 5 run return run function mttide:shaft/dual/run/1/23
