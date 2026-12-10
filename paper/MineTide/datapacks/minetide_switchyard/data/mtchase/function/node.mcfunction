scoreboard players set #cell mt.chase 0
execute if predicate mtchase:cellbit/0 run scoreboard players add #cell mt.chase 1
execute if predicate mtchase:cellbit/1 run scoreboard players add #cell mt.chase 2
execute if predicate mtchase:cellbit/2 run scoreboard players add #cell mt.chase 4
execute if predicate mtchase:cellbit/3 run scoreboard players add #cell mt.chase 8
execute if predicate mtchase:cellbit/4 run scoreboard players add #cell mt.chase 16
execute if predicate mtchase:cellbit/5 run scoreboard players add #cell mt.chase 32
execute if predicate mtchase:cellbit/6 run scoreboard players add #cell mt.chase 64
execute if predicate mtchase:cellbit/7 run scoreboard players add #cell mt.chase 128
execute if predicate mtchase:cellbit/8 run scoreboard players add #cell mt.chase 256
execute if predicate mtchase:cellbit/9 run scoreboard players add #cell mt.chase 512
execute if predicate mtchase:cellbit/10 run scoreboard players add #cell mt.chase 1024
execute if predicate mtchase:cellbit/11 run scoreboard players add #cell mt.chase 2048
return run scoreboard players get #cell mt.chase
