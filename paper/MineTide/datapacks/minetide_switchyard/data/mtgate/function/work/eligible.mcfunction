execute unless dimension minecraft:overworld run return 0
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute unless entity @s[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator] run return 0
execute if entity @s[nbt={Health:0.0f}] run return 0
return 1
