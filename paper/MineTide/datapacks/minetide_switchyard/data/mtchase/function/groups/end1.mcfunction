scoreboard players set #expiry1 mt.chase 0
scoreboard players set #life1 mt.chase 0
tag @a[tag=mt.hunt1] remove mt.hunt1
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=1}] at @s run function mtchase:release
