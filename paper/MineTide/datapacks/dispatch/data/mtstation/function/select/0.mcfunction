advancement revoke @s only mtstation:select/0
execute unless entity @s[tag=mtg.member,gamemode=adventure] run return 0
execute if score #phase mtg.match matches 1.. run return 0
execute store result score #tick mt.station run time query gametime
execute if score @s mt.station = #tick mt.station run return 0
scoreboard players operation @s mt.station = #tick mt.station
execute store result score #draw mt.station run random value 1..6
execute if score #draw mt.station matches 1 run scoreboard players set #choice mt.maps 1
execute if score #draw mt.station matches 1 run function mtstation:frame/1
execute if score #draw mt.station matches 2 run scoreboard players set #choice mt.maps 2
execute if score #draw mt.station matches 2 run function mtstation:frame/2
execute if score #draw mt.station matches 3 run scoreboard players set #choice mt.maps 4
execute if score #draw mt.station matches 3 run function mtstation:frame/3
execute if score #draw mt.station matches 4 run scoreboard players set #choice mt.maps 5
execute if score #draw mt.station matches 4 run function mtstation:frame/4
execute if score #draw mt.station matches 5 run scoreboard players set #choice mt.maps 6
execute if score #draw mt.station matches 5 run function mtstation:frame/5
execute if score #draw mt.station matches 6 run scoreboard players set #choice mt.maps 7
execute if score #draw mt.station matches 6 run function mtstation:frame/6
scoreboard players operation #paint mt.maps = #choice mt.maps
playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.75 1.15
