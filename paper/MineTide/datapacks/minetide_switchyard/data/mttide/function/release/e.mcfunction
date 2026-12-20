execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute unless dimension minecraft:overworld run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,x=0,y=64,z=0,dx=127,dy=47,dz=127] run return 0
execute unless score #site mtg.sys matches 1 run return 0
execute if score #active mt.wave matches 1 run return 0
execute if score #cool mt.wave matches 1.. run return 0
scoreboard players set #demo mt.wave 0
scoreboard players set #source mt.wave 1
function mtach:journal/early
return run function mttide:world/start
