scoreboard players operation #active mt.maps = #build mt.maps
scoreboard players set #build mt.maps 0
scoreboard players set #part mtg.match 0
data remove storage mtnpc:shaft furnishings
scoreboard players reset #book_burden mtg.match
scoreboard players reset #book_gap mtg.match
scoreboard players set #panels mtg.match 0
function mtgame:arena/corners
function mtgame:containers/load
function mtgame:ore/load
function mtgame:ore/reset
function mtgame:sidebar/load
function mtnpc:load
function mtgate:load
function mttide:load
function mtroller:load
function mtgate:match/reset
function mtgate:service
function mtnpc:stations
execute if score #active mt.maps matches 1 run function mtengine:restore_1
execute if score #active mt.maps matches 2 run function mtengine:restore_2
execute if score #active mt.maps matches 4..6 run function mtroller:match/reset
execute if score #op mtg.match matches 3 run return run function mtengine:preview
execute in minecraft:overworld run function hub:depart
scoreboard players set #departed mtg.match 1
