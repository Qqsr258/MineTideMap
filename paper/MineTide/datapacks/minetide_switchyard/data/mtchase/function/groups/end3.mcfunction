scoreboard players set #expiry3 mt.chase 0
scoreboard players set #life3 mt.chase 0
tag @a[tag=mt.hunt3] remove mt.hunt3
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=3}] at @s run function mtchase:release
