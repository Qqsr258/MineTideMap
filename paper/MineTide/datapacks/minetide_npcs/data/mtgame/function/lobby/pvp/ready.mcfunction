execute unless loaded 16 140 32 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 16 140 48 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 16 140 64 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 32 140 32 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 32 140 48 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 32 140 64 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 48 140 32 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 48 140 48 run return run schedule function mtgame:lobby/pvp/ready 2t replace
execute unless loaded 48 140 64 run return run schedule function mtgame:lobby/pvp/ready 2t replace
function mtgame:lobby/pvp/build
function mtgame:lobby/pvp/door
scoreboard players set #pvp mtg.match 1
execute if score #pvp16_32 mtg.match matches 1 run forceload remove 16 32
scoreboard players reset #pvp16_32 mtg.match
execute if score #pvp16_48 mtg.match matches 1 run forceload remove 16 48
scoreboard players reset #pvp16_48 mtg.match
execute if score #pvp16_64 mtg.match matches 1 run forceload remove 16 64
scoreboard players reset #pvp16_64 mtg.match
execute if score #pvp32_32 mtg.match matches 1 run forceload remove 32 32
scoreboard players reset #pvp32_32 mtg.match
execute if score #pvp32_48 mtg.match matches 1 run forceload remove 32 48
scoreboard players reset #pvp32_48 mtg.match
execute if score #pvp32_64 mtg.match matches 1 run forceload remove 32 64
scoreboard players reset #pvp32_64 mtg.match
execute if score #pvp48_32 mtg.match matches 1 run forceload remove 48 32
scoreboard players reset #pvp48_32 mtg.match
execute if score #pvp48_48 mtg.match matches 1 run forceload remove 48 48
scoreboard players reset #pvp48_48 mtg.match
execute if score #pvp48_64 mtg.match matches 1 run forceload remove 48 64
scoreboard players reset #pvp48_64 mtg.match
