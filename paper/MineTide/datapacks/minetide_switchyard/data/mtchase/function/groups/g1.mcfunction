execute unless score #life1 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=1},limit=1] run return 0
execute if score #life1 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=1}] at @s as @a[tag=mt.hunt1,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew1
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=1}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target1
execute if score #life1 mt.chase matches 1.. unless score #expiry1 mt.chase matches 1.. run function mtchase:groups/lost1
execute if score #expiry1 mt.chase matches 1.. if score #clock mt.chase >= #expiry1 mt.chase run return run function mtchase:groups/end1
execute if score #expiry1 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry1 mt.chase
execute unless score #life1 mt.chase matches 1.. run return run function mtchase:groups/end1
execute unless entity @a[tag=mt.hunt1,tag=mt_ready,limit=1] run return run function mtchase:groups/end1
scoreboard players set #pursuit mt.chase 1
