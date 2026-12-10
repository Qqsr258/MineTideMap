function mtchase:runner_cell
execute as @a[tag=mt_ready,distance=..8,sort=nearest] unless score #found mt.chase matches 1 run function mtchase:groups/try10
