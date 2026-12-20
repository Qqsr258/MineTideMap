advancement revoke @s only mtstation:select/3
execute unless entity @s[tag=mtg.member,gamemode=adventure] run return 0
execute if score #phase mtg.match matches 1.. run return 0
execute store result score #tick mt.station run time query gametime
execute if score @s mt.station = #tick mt.station run return 0
scoreboard players operation @s mt.station = #tick mt.station
scoreboard players set #choice mt.maps 4
function mtstation:frame/3
scoreboard players operation #paint mt.maps = #choice mt.maps
playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.75 1.15
