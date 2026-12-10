execute unless score #life7 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=7},limit=1] run return 0
execute if score #life7 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=7}] at @s as @a[tag=mt.hunt7,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew7
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=7}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target7
execute if score #life7 mt.chase matches 1.. unless score #expiry7 mt.chase matches 1.. run function mtchase:groups/lost7
execute if score #expiry7 mt.chase matches 1.. if score #clock mt.chase >= #expiry7 mt.chase run return run function mtchase:groups/end7
execute if score #expiry7 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry7 mt.chase
execute unless score #life7 mt.chase matches 1.. run return run function mtchase:groups/end7
execute unless entity @a[tag=mt.hunt7,tag=mt_ready,limit=1] run return run function mtchase:groups/end7
scoreboard players set #pursuit mt.chase 1
