execute unless score #life10 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=10},limit=1] run return 0
execute if score #life10 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=10}] at @s as @a[tag=mt.hunt10,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew10
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=10}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target10
execute if score #life10 mt.chase matches 1.. unless score #expiry10 mt.chase matches 1.. run function mtchase:groups/lost10
execute if score #expiry10 mt.chase matches 1.. if score #clock mt.chase >= #expiry10 mt.chase run return run function mtchase:groups/end10
execute if score #expiry10 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry10 mt.chase
execute unless score #life10 mt.chase matches 1.. run return run function mtchase:groups/end10
execute unless entity @a[tag=mt.hunt10,tag=mt_ready,limit=1] run return run function mtchase:groups/end10
scoreboard players set #pursuit mt.chase 1
