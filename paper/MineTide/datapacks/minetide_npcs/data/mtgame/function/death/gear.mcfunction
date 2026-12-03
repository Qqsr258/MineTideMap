execute as @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] run function mtgame:death/clear_stage
summon minecraft:armor_stand ~ ~ ~ {Tags:["mtg.risk_stage"],Marker:1b,Invisible:1b,NoGravity:1b,HandDropChances:[0f,0f]}
data modify storage mtgame:gear_risk eligible set value []
data modify storage mtgame:gear_risk choices set value []
execute if items entity @s hotbar.0 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.0"}
execute if items entity @s hotbar.1 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.1"}
execute if items entity @s hotbar.2 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.2"}
execute if items entity @s hotbar.3 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.3"}
execute if items entity @s hotbar.4 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.4"}
execute if items entity @s hotbar.5 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.5"}
execute if items entity @s hotbar.6 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.6"}
execute if items entity @s hotbar.7 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.7"}
execute if items entity @s hotbar.8 #mtgame:death/gear run function mtgame:death/slot {slot:"hotbar.8"}
execute if items entity @s inventory.0 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.0"}
execute if items entity @s inventory.1 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.1"}
execute if items entity @s inventory.2 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.2"}
execute if items entity @s inventory.3 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.3"}
execute if items entity @s inventory.4 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.4"}
execute if items entity @s inventory.5 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.5"}
execute if items entity @s inventory.6 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.6"}
execute if items entity @s inventory.7 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.7"}
execute if items entity @s inventory.8 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.8"}
execute if items entity @s inventory.9 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.9"}
execute if items entity @s inventory.10 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.10"}
execute if items entity @s inventory.11 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.11"}
execute if items entity @s inventory.12 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.12"}
execute if items entity @s inventory.13 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.13"}
execute if items entity @s inventory.14 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.14"}
execute if items entity @s inventory.15 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.15"}
execute if items entity @s inventory.16 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.16"}
execute if items entity @s inventory.17 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.17"}
execute if items entity @s inventory.18 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.18"}
execute if items entity @s inventory.19 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.19"}
execute if items entity @s inventory.20 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.20"}
execute if items entity @s inventory.21 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.21"}
execute if items entity @s inventory.22 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.22"}
execute if items entity @s inventory.23 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.23"}
execute if items entity @s inventory.24 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.24"}
execute if items entity @s inventory.25 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.25"}
execute if items entity @s inventory.26 #mtgame:death/gear run function mtgame:death/slot {slot:"inventory.26"}
execute if items entity @s armor.head #mtgame:death/gear run function mtgame:death/slot {slot:"armor.head"}
execute if items entity @s armor.legs #mtgame:death/gear run function mtgame:death/slot {slot:"armor.legs"}
execute if items entity @s armor.feet #mtgame:death/gear run function mtgame:death/slot {slot:"armor.feet"}
execute if items entity @s weapon.offhand #mtgame:death/gear run function mtgame:death/slot {slot:"weapon.offhand"}
execute store result score #eligible mtg.match run data get storage mtgame:gear_risk eligible
function mtgame:death/threshold
execute if score #eligible mtg.match matches 1.. run function mtgame:death/roll
execute store result score #last mtg.match run data get storage mtgame:gear_risk choices
scoreboard players remove #last mtg.match 1
execute store result storage mtgame:gear_risk draw.last int 1 run scoreboard players get #last mtg.match
execute if score #last mtg.match matches 0.. run function mtgame:death/draw with storage mtgame:gear_risk draw
execute as @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] run function mtgame:death/clear_stage
data remove storage mtgame:gear_risk eligible
data remove storage mtgame:gear_risk choices
data remove storage mtgame:gear_risk draw
data remove storage mtgame:gear_risk risk
data remove storage mtgame:gear_risk item
