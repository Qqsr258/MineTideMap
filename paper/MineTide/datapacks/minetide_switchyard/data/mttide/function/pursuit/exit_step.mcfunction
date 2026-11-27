scoreboard players set @s mt.mode 4
scoreboard players set @s mt.wait 0
scoreboard players set @s mt.target 0
scoreboard players set @s mt.miss 0
execute if score #route mt.ai matches 2 run function mttide:mob/arrive
