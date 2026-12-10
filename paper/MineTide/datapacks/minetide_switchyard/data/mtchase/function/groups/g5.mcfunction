execute unless score #life5 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=5},limit=1] run return 0
execute if score #life5 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=5}] at @s as @a[tag=mt.hunt5,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew5
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=5}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target5
execute if score #life5 mt.chase matches 1.. unless score #expiry5 mt.chase matches 1.. run function mtchase:groups/lost5
execute if score #expiry5 mt.chase matches 1.. if score #clock mt.chase >= #expiry5 mt.chase run return run function mtchase:groups/end5
execute if score #expiry5 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry5 mt.chase
execute unless score #life5 mt.chase matches 1.. run return run function mtchase:groups/end5
execute unless entity @a[tag=mt.hunt5,tag=mt_ready,limit=1] run return run function mtchase:groups/end5
scoreboard players set #pursuit mt.chase 1
