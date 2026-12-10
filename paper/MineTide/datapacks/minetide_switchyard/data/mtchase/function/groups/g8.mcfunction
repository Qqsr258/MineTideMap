execute unless score #life8 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=8},limit=1] run return 0
execute if score #life8 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=8}] at @s as @a[tag=mt.hunt8,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew8
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=8}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target8
execute if score #life8 mt.chase matches 1.. unless score #expiry8 mt.chase matches 1.. run function mtchase:groups/lost8
execute if score #expiry8 mt.chase matches 1.. if score #clock mt.chase >= #expiry8 mt.chase run return run function mtchase:groups/end8
execute if score #expiry8 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry8 mt.chase
execute unless score #life8 mt.chase matches 1.. run return run function mtchase:groups/end8
execute unless entity @a[tag=mt.hunt8,tag=mt_ready,limit=1] run return run function mtchase:groups/end8
scoreboard players set #pursuit mt.chase 1
