scoreboard players set #expiry4 mt.chase 0
scoreboard players set #life4 mt.chase 0
tag @a[tag=mt.hunt4] remove mt.hunt4
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=4}] at @s run function mtchase:release
