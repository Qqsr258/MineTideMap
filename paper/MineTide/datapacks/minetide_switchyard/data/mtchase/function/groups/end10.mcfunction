scoreboard players set #expiry10 mt.chase 0
scoreboard players set #life10 mt.chase 0
tag @a[tag=mt.hunt10] remove mt.hunt10
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=10}] at @s run function mtchase:release
