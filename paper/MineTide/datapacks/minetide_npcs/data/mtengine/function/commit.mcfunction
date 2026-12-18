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
execute if loaded 46 140 34 run function mtgame:lobby/place_rulebook
execute unless score #classic mt.edit matches 1 if score #active mt.maps matches 1 run fill 22 112 107 27 112 107 minecraft:air
execute unless score #shaft mt.edit matches 1 if score #active mt.maps matches 2 run setblock 22 112 107 minecraft:blue_ice
execute unless score #shaft mt.edit matches 1 if score #active mt.maps matches 2 run setblock 23 112 107 minecraft:packed_ice
execute unless score #shaft mt.edit matches 1 if score #active mt.maps matches 2 run setblock 24 112 107 minecraft:clay
execute unless score #shaft mt.edit matches 1 if score #active mt.maps matches 2 run setblock 25 112 107 minecraft:light_gray_wool
execute unless score #shaft mt.edit matches 1 if score #active mt.maps matches 2 run setblock 26 112 107 minecraft:cracked_stone_bricks
execute unless score #shaft mt.edit matches 1 if score #active mt.maps matches 2 run setblock 27 112 107 minecraft:deepslate[axis=y]
execute if score #active mt.maps matches 1 run function mtengine:restore_1
execute if score #active mt.maps matches 2 run function mtengine:restore_2
kill @e[type=minecraft:item,x=0,y=32,z=0,dx=159,dy=95,dz=159]
kill @e[type=minecraft:experience_orb,x=0,y=32,z=0,dx=159,dy=95,dz=159]
execute if score #cancel mt.maps matches 1 run function mtengine:finish_cancel

execute if score #active mt.maps matches 4 run function mtengine:restore_3
execute if score #active mt.maps matches 5 run function mtengine:restore_4
execute if score #active mt.maps matches 6 run function mtengine:restore_5
