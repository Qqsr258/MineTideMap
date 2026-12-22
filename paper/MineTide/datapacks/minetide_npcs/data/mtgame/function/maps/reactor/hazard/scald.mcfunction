scoreboard players operation @s mtg.heat = #elapsed mtg.match
execute store success score #hurt mt.reactor run damage @s 8 mtgame:molten
execute if score #hurt mt.reactor matches 1 run effect give @s minecraft:slowness 2 1 true
