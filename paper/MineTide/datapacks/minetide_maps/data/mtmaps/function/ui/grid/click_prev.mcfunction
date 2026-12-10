advancement revoke @s only mtmaps:wall/prev
execute unless score #phase mtg.match matches 0 run return 0
execute unless dimension minecraft:overworld run return 0
execute unless entity @s[x=29,y=139,z=13,dx=22,dy=10,dz=22] run return 0
execute if score #wallpage mt.maps matches 1.. run scoreboard players remove #wallpage mt.maps 1
function mtmaps:ui/grid/render
