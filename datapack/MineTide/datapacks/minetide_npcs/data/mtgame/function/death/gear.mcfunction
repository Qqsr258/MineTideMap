execute as @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] run function mtgame:death/clear_stage
summon minecraft:armor_stand ~ ~ ~ {Tags:["mtg.risk_stage"],Marker:1b,Invisible:1b,NoGravity:1b,HandDropChances:[0f,0f]}
scoreboard players set #lost mtg.match 0
execute if items entity @s hotbar.0 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.0"}
execute if items entity @s hotbar.1 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.1"}
execute if items entity @s hotbar.2 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.2"}
execute if items entity @s hotbar.3 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.3"}
execute if items entity @s hotbar.4 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.4"}
execute if items entity @s hotbar.5 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.5"}
execute if items entity @s hotbar.6 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.6"}
execute if items entity @s hotbar.7 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.7"}
execute if items entity @s hotbar.8 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"hotbar.8"}
execute if items entity @s inventory.0 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.0"}
execute if items entity @s inventory.1 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.1"}
execute if items entity @s inventory.2 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.2"}
execute if items entity @s inventory.3 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.3"}
execute if items entity @s inventory.4 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.4"}
execute if items entity @s inventory.5 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.5"}
execute if items entity @s inventory.6 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.6"}
execute if items entity @s inventory.7 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.7"}
execute if items entity @s inventory.8 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.8"}
execute if items entity @s inventory.9 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.9"}
execute if items entity @s inventory.10 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.10"}
execute if items entity @s inventory.11 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.11"}
execute if items entity @s inventory.12 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.12"}
execute if items entity @s inventory.13 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.13"}
execute if items entity @s inventory.14 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.14"}
execute if items entity @s inventory.15 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.15"}
execute if items entity @s inventory.16 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.16"}
execute if items entity @s inventory.17 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.17"}
execute if items entity @s inventory.18 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.18"}
execute if items entity @s inventory.19 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.19"}
execute if items entity @s inventory.20 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.20"}
execute if items entity @s inventory.21 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.21"}
execute if items entity @s inventory.22 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.22"}
execute if items entity @s inventory.23 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.23"}
execute if items entity @s inventory.24 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.24"}
execute if items entity @s inventory.25 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.25"}
execute if items entity @s inventory.26 * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"inventory.26"}
execute if items entity @s armor.head * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"armor.head"}
execute if items entity @s armor.legs * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"armor.legs"}
execute if items entity @s armor.feet * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"armor.feet"}
execute if items entity @s weapon.offhand * if predicate mtgame:death/downgrade run function mtgame:death/slot {slot:"weapon.offhand"}
execute as @e[type=minecraft:armor_stand,tag=mtg.risk_stage,distance=..0.1,limit=1] run function mtgame:death/clear_stage
data remove storage mtgame:gear_risk item
execute if score #lost mtg.match matches 1.. run tellraw @s [{"translate":"minetide.text.a81496c401f6","fallback":"倒地下调了 ","color":"yellow"},{"score":{"name":"#lost","objective":"mtg.match"}},{"translate":"minetide.text.48b4de338f76","fallback":" 件装备的等级，可到铁匠处重新升级。"}]
