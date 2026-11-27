function mttide:pursuit/player_step
execute if score #route mt.ai matches 2 facing entity @a[tag=mt_goal,limit=1] feet run rotate @s ~ 0
execute if score @s mt.hit matches ..0 if entity @a[tag=mt_goal,distance=..1.85,limit=1] run function mttide:combat/strike
execute if score #contact mt.ai matches 1 if score #route mt.ai matches 0 run scoreboard players set #route mt.ai 2
