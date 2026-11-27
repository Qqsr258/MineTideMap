execute unless dimension minecraft:overworld run return 0
execute unless score #phase mtg.match matches 1 run return 0
execute unless entity @s[tag=mtg.kitted] run return 0
execute unless score @s mtg.round = #round mtg.match run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless entity @s[team=mt_north] run return 0
execute positioned 44.5 78 20.5 unless entity @s[distance=..6] run return 0
execute positioned 44.5 78 20.5 unless entity @e[type=minecraft:villager,tag=station_north_shop,distance=..0.25,limit=1] run return 0
scoreboard players set #wing mtn.sys 1
return 1
