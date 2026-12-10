function mtchase:destination
execute store result score #dir mt.chase run function mtchase:query with storage mtchase:q route
execute unless score #dir mt.chase matches 1..9 run return 0
tag @a[tag=mt.hunt4] remove mt.hunt4
tag @s add mt.hunt4
scoreboard players set #found mt.chase 1
