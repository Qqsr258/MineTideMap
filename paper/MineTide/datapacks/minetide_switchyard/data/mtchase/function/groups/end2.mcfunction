scoreboard players set #expiry2 mt.chase 0
scoreboard players set #life2 mt.chase 0
tag @a[tag=mt.hunt2] remove mt.hunt2
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=2}] at @s run function mtchase:release
