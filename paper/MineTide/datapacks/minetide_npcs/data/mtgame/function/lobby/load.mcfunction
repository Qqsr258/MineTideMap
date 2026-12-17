scoreboard objectives add mt.menu trigger
scoreboard objectives add mt.exit trigger
scoreboard objectives add mt.goal trigger
scoreboard objectives add mt.limit trigger
scoreboard objectives add mt.growth trigger
scoreboard objectives add mt.wavegap trigger
scoreboard objectives add mt.asym trigger
scoreboard objectives add mtg.pad dummy
scoreboard objectives add mtg.action dummy
scoreboard objectives add mtg.confirm dummy
scoreboard objectives add mtg.logout minecraft.custom:minecraft.leave_game
scoreboard players reset #book_burden mtg.match
scoreboard players reset #host mtg.match
scoreboard players reset #serial mtg.match
execute unless score #goal mtg.match matches 5..100 run scoreboard players set #goal mtg.match 25
execute unless score #limit mtg.match matches 0..60 run scoreboard players set #limit mtg.match 20
execute unless score #growth mtg.match matches 1..10 run scoreboard players set #growth mtg.match 3
execute unless score #wavegap mtg.match matches 1..300 run scoreboard players set #wavegap mtg.match 90
execute unless score #asym mtg.match matches 0..2 run scoreboard players set #asym mtg.match 0
execute unless score #pvp mtg.match matches 1 run schedule function mtgame:lobby/pvp/install 3t replace
