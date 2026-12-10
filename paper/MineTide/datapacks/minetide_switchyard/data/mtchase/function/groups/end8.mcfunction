scoreboard players set #expiry8 mt.chase 0
scoreboard players set #life8 mt.chase 0
tag @a[tag=mt.hunt8] remove mt.hunt8
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=8}] at @s run function mtchase:release
