data modify storage mtgame:gear_risk item set from entity @s HandItems[0]
$execute store result score #lowered mtg.match run function mtgame:death/$(operation)
execute unless score #lowered mtg.match matches 1.. run return 0
data modify storage mtgame:gear_risk risk.item set from storage mtgame:gear_risk item
data modify storage mtgame:gear_risk risk.new set string storage mtgame:gear_risk item.id 10
data modify storage mtgame:gear_risk eligible append from storage mtgame:gear_risk risk
