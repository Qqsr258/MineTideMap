function mtach:journal/mark_repair with storage mtgame:gear_risk risk
data modify entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems set value [{},{}]
data modify entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:gear_risk risk.item
execute unless items entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] weapon.mainhand * run return 0
$execute store success score #delivered mtg.match run item replace entity @s $(slot) from entity @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] weapon.mainhand
execute unless score #delivered mtg.match matches 1 run return 0
$execute if data storage mtgame:gear_risk risk{old:"$(new)"} run tellraw @s [{"translate":"minetide.text.ed75e5a4dd7d","fallback":"阵亡降级　","color":"yellow"},{"translate":"item.minecraft.$(old)"}]
$execute unless data storage mtgame:gear_risk risk{old:"$(new)"} run tellraw @s [{"translate":"minetide.text.ed75e5a4dd7d","fallback":"阵亡降级　","color":"yellow"},{"translate":"item.minecraft.$(old)"},{"text":" → "},{"translate":"item.minecraft.$(new)"}]
function mtgame:death/report_enchants
