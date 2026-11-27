gamemode spectator @s
scoreboard players set @s mtg.deaths 0
tag @s add mtg.down
function mtgame:burden/clear
function mtgame:death/gear
data modify storage mtgame:death site set from entity @s LastDeathLocation
data modify storage mtgame:death site.x set from storage mtgame:death site.pos[0]
data modify storage mtgame:death site.y set from storage mtgame:death site.pos[1]
data modify storage mtgame:death site.z set from storage mtgame:death site.pos[2]
function mtgame:death/site with storage mtgame:death site
title @s title {"translate":"minetide.text.50089fd0aa55","fallback":"已阵亡","color":"gray"}
