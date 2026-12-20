execute if score #choice mt.maps matches 1 run function mtstation:frame/1
execute if score #choice mt.maps matches 2 run function mtstation:frame/2
execute if score #choice mt.maps matches 4 run function mtstation:frame/3
execute if score #choice mt.maps matches 5 run function mtstation:frame/4
execute if score #choice mt.maps matches 6 run function mtstation:frame/5
execute if score #choice mt.maps matches 7 run function mtstation:frame/6
execute if score #choice mt.maps matches 3 run kill @e[tag=mt.green]
scoreboard players operation #paint mt.maps = #choice mt.maps
