execute store result score @s mt.cnode run function mtchase:locate
execute store result storage mtchase:q route.s int 1 run scoreboard players get @s mt.cnode
scoreboard players operation #bucket mt.chase = @s mt.cnode
scoreboard players operation #bucket mt.chase /= #128 mt.chase
execute store result storage mtchase:q route.r int 1 run scoreboard players get #bucket mt.chase
