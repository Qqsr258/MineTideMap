data modify entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems set value [{},{}]
$execute store success score #copied mtg.match run item replace entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] weapon.mainhand from entity @s $(slot)
execute unless score #copied mtg.match matches 1 run return 0
$data modify storage mtgame:gear_risk risk set value {slot:"$(slot)"}
data modify storage mtgame:gear_risk risk.old set string entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems[0].id 10
data modify storage mtgame:gear_risk risk.levels set from entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems[0].components."minecraft:enchantments".levels
execute as @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] run function mtgame:death/candidate {operation:"lower"}
execute as @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] run function mtgame:death/candidate {operation:"lower_enchant"}
