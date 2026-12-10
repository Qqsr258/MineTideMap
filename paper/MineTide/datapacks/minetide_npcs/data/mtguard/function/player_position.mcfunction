execute store result storage mtguard:run coords.x int 1 run data get entity @s Pos[0]
execute store result storage mtguard:run coords.z int 1 run data get entity @s Pos[2]
execute store result score #y mtguard.work run data get entity @s Pos[1]
scoreboard players remove #y mtguard.work 73
execute store result storage mtguard:run coords.y int 1 run scoreboard players get #y mtguard.work
