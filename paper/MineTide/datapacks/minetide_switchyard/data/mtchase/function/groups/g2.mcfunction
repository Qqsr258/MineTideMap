execute unless score #life2 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=2},limit=1] run return 0
execute if score #life2 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=2}] at @s as @a[tag=mt.hunt2,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew2
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=2}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target2
execute if score #life2 mt.chase matches 1.. unless score #expiry2 mt.chase matches 1.. run function mtchase:groups/lost2
execute if score #expiry2 mt.chase matches 1.. if score #clock mt.chase >= #expiry2 mt.chase run return run function mtchase:groups/end2
execute if score #expiry2 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry2 mt.chase
execute unless score #life2 mt.chase matches 1.. run return run function mtchase:groups/end2
execute unless entity @a[tag=mt.hunt2,tag=mt_ready,limit=1] run return run function mtchase:groups/end2
scoreboard players set #pursuit mt.chase 1
