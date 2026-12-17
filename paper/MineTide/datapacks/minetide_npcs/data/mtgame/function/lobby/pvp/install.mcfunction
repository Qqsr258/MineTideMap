execute if score #pvp mtg.match matches 1 run return 0
execute unless score #room mtg.match matches 2 run return 0
execute unless score #pvp16_32 mtg.match matches 1 store success score #pvp16_32 mtg.match run forceload add 16 32
execute unless score #pvp16_48 mtg.match matches 1 store success score #pvp16_48 mtg.match run forceload add 16 48
execute unless score #pvp16_64 mtg.match matches 1 store success score #pvp16_64 mtg.match run forceload add 16 64
execute unless score #pvp32_32 mtg.match matches 1 store success score #pvp32_32 mtg.match run forceload add 32 32
execute unless score #pvp32_48 mtg.match matches 1 store success score #pvp32_48 mtg.match run forceload add 32 48
execute unless score #pvp32_64 mtg.match matches 1 store success score #pvp32_64 mtg.match run forceload add 32 64
execute unless score #pvp48_32 mtg.match matches 1 store success score #pvp48_32 mtg.match run forceload add 48 32
execute unless score #pvp48_48 mtg.match matches 1 store success score #pvp48_48 mtg.match run forceload add 48 48
execute unless score #pvp48_64 mtg.match matches 1 store success score #pvp48_64 mtg.match run forceload add 48 64
schedule function mtgame:lobby/pvp/ready 2t replace
