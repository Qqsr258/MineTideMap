scoreboard players set #pulse mt.roll 0
execute unless loaded 54 78 68 run return 0
execute unless score #installed mt.roll matches 1 run function mtroller:site/claim
execute unless score #installed mt.roll matches 1 run return 0
execute if score #dirty mt.roll matches 2 run function mtroller:sync
execute if block 53 79 68 minecraft:lodestone positioned 53.5 78.97 68.5 unless entity @e[type=minecraft:interaction,tag=mtroller.panel.0,distance=..0.1] run summon minecraft:interaction ~ ~ ~ {UUID:[I;1117771887,1694519682,-1271018370,952085943],Tags:["mtroller.panel.0"],width:1.06f,height:1.06f,response:1b,Invulnerable:1b,Silent:1b}
execute unless block 53 79 68 minecraft:lodestone positioned 53.5 78.97 68.5 if entity @e[type=minecraft:interaction,tag=mtroller.panel.0,distance=..0.1] run kill @e[type=minecraft:interaction,tag=mtroller.panel.0,distance=..0.1]
execute if block 54 79 67 minecraft:lodestone positioned 54.5 78.97 67.5 unless entity @e[type=minecraft:interaction,tag=mtroller.panel.1,distance=..0.1] run summon minecraft:interaction ~ ~ ~ {UUID:[I;-231775889,430923709,-1274226291,410374833],Tags:["mtroller.panel.1"],width:1.06f,height:1.06f,response:1b,Invulnerable:1b,Silent:1b}
execute unless block 54 79 67 minecraft:lodestone positioned 54.5 78.97 67.5 if entity @e[type=minecraft:interaction,tag=mtroller.panel.1,distance=..0.1] run kill @e[type=minecraft:interaction,tag=mtroller.panel.1,distance=..0.1]
