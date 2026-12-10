scoreboard players set #expiry6 mt.chase 0
scoreboard players set #life6 mt.chase 0
tag @a[tag=mt.hunt6] remove mt.hunt6
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=6}] at @s run function mtchase:release
