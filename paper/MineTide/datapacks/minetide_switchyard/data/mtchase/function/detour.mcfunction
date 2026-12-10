execute unless score #destination mt.chase matches 1 as @a[tag=mt_goal,limit=1] run function mtchase:detour_endpoint
function mtchase:runner_cell
execute store result score #dir mt.chase run function mtchase:query with storage mtchase:q route
execute if score #dir mt.chase matches 17..25 run scoreboard players remove #dir mt.chase 16
execute unless score #dir mt.chase matches 2..9 run return 0
execute store result storage mtchase:q route.d int 1 run scoreboard players get #dir mt.chase
function mtchase:neighbor with storage mtchase:q route
