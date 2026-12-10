function mtchase:runner_cell
execute as @a[tag=mt.hunt10,tag=mt_ready,limit=1] run function mtchase:destination
execute store result score #dir mt.chase run function mtchase:query with storage mtchase:q route
execute if score #dir mt.chase matches 1..9 run scoreboard players set #found mt.chase 1
