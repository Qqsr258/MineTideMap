execute unless score #life3 mt.chase matches 1.. unless entity @e[type=husk,tag=mt.candidate,scores={mt.squad=3},limit=1] run return 0
execute if score #life3 mt.chase matches 1.. as @e[type=husk,tag=mt.candidate,scores={mt.squad=3}] at @s as @a[tag=mt.hunt3,tag=mt_ready,distance=..8,limit=1] if predicate mtquick:reachable run return run function mtchase:groups/renew3
execute as @e[type=husk,tag=mt.candidate,scores={mt.squad=3}] at @s as @a[tag=mt_ready,distance=..8,sort=nearest] if predicate mtquick:reachable run return run function mtchase:groups/new_target3
execute if score #life3 mt.chase matches 1.. unless score #expiry3 mt.chase matches 1.. run function mtchase:groups/lost3
execute if score #expiry3 mt.chase matches 1.. if score #clock mt.chase >= #expiry3 mt.chase run return run function mtchase:groups/end3
execute if score #expiry3 mt.chase matches 1.. run scoreboard players operation #wake mt.chase < #expiry3 mt.chase
execute unless score #life3 mt.chase matches 1.. run return run function mtchase:groups/end3
execute unless entity @a[tag=mt.hunt3,tag=mt_ready,limit=1] run return run function mtchase:groups/end3
scoreboard players set #pursuit mt.chase 1
