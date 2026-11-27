data modify entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems set value [{},{}]
$execute store success score #copied mtg.match run item replace entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] weapon.mainhand from entity @s $(slot)
execute unless score #copied mtg.match matches 1 run return 0
data modify storage mtgame:gear_risk item set from entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems[0]
execute as @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] unless function mtgame:death/lower run return 0
data modify entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems set value [{},{}]
data modify entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:gear_risk item
execute unless items entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] weapon.mainhand * run return 0
$execute store success score #delivered mtg.match run item replace entity @s $(slot) from entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] weapon.mainhand
execute if score #delivered mtg.match matches 1 run scoreboard players add #lost mtg.match 1
