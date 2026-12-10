function mtchase:destination
execute store result score #dir mt.chase run function mtchase:query with storage mtchase:q route
execute unless score #dir mt.chase matches 1..9 run return 0
tag @a[tag=mt.hunt10] remove mt.hunt10
tag @s add mt.hunt10
scoreboard players set #found mt.chase 1
