execute unless score #show mtg.side matches 1 run function mtgame:sidebar/show
execute if score #delay mtg.side matches 1.. run return run scoreboard players remove #delay mtg.side 1
scoreboard players set #delay mtg.side 3
function mtgame:sidebar/north
function mtgame:sidebar/east
