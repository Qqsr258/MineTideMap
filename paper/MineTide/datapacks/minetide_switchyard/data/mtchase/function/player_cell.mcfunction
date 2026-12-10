execute store result score @s mt.cnode run function mtchase:locate
scoreboard players operation @s mt.cb = @s mt.cnode
scoreboard players operation @s mt.cb /= #16 mt.chase
scoreboard players operation @s mt.ci = @s mt.cnode
scoreboard players operation @s mt.ci %= #16 mt.chase
