scoreboard players set @s mt.wait 0
scoreboard players add @s mt.apart 1
scoreboard players add @s mt.sample 1
execute if score @s mt.sample matches 20.. run function mttide:pursuit/check_gap
execute if score @s mt.apart matches 320.. run function mttide:pursuit/other_goal
