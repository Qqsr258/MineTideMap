scoreboard players set #expiry9 mt.chase 0
scoreboard players set #life9 mt.chase 0
tag @a[tag=mt.hunt9] remove mt.hunt9
execute as @e[type=husk,tag=mt.dual_chasing,scores={mt.squad=9}] at @s run function mtchase:release
