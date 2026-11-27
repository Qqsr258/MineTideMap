execute unless data storage mttide:field_work pending run return 0
execute unless score @s mt.fturn matches 0..4 run scoreboard players set @s mt.fturn 0
execute if score @s mt.fturn matches 0 run return run function mttide:field/select_0
execute if score @s mt.fturn matches 1 run return run function mttide:field/select_1
execute if score @s mt.fturn matches 2 run return run function mttide:field/select_2
execute if score @s mt.fturn matches 3 run return run function mttide:field/select_3
execute if score @s mt.fturn matches 4 run return run function mttide:field/select_4
