execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute unless dimension minecraft:overworld run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,x=-32,y=32,z=-32,dx=191,dy=94,dz=191] run return 0
execute unless score #site mtg.sys matches 1 run return 0
execute if score #active mt.wave matches 1 run return 0
execute if score #cool mt.wave matches 1.. run return 0
scoreboard players set #demo mt.wave 0
scoreboard players set #source mt.wave 1
return run function mttide:world/start
