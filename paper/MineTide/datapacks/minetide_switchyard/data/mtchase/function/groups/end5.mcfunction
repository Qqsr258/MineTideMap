scoreboard players set #expiry5 mt.chase 0
scoreboard players set #life5 mt.chase 0
tag @a[tag=mt.hunt5] remove mt.hunt5
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=5}] at @s run function mtchase:release
