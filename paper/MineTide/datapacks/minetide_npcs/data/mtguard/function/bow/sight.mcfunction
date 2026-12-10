execute unless block ~ ~ ~ #mtguard:vision run return 0
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @a[tag=mtguard.target,dx=0,dy=0,dz=0] run return 1
scoreboard players remove #ray mtguard.work 1
execute if score #ray mtguard.work matches ..0 run return 0
execute positioned ^ ^ ^0.65 run return run function mtguard:bow/sight
