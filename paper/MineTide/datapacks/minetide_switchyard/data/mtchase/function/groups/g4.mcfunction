execute unless score #life4 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=4},limit=1] run return 0
execute if score #life4 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=4}] at @s as @a[tag=mt.hunt4,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew4
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=4}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target4
execute if score #life4 mt.chase matches 1.. unless score #expiry4 mt.chase matches 1.. run function mtchase:groups/lost4
execute if score #expiry4 mt.chase matches 1.. if score #clock mt.chase >= #expiry4 mt.chase run return run function mtchase:groups/end4
execute if score #expiry4 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry4 mt.chase
execute unless score #life4 mt.chase matches 1.. run return run function mtchase:groups/end4
execute unless entity @a[tag=mt.hunt4,tag=mt_ready,limit=1] run return run function mtchase:groups/end4
scoreboard players set #pursuit mt.chase 1
