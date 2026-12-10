scoreboard players set #expiry7 mt.chase 0
scoreboard players set #life7 mt.chase 0
tag @a[tag=mt.hunt7] remove mt.hunt7
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=7}] at @s run function mtchase:release
