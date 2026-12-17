execute if score #active mt.maps matches 3 if score #part mtg.match matches 400.. run return run function mtgame:arena/finish
execute if score #active mt.maps matches 3 run return run scoreboard players set #restore mt.edit 3
execute if score #active mt.maps matches 1 if score #classic mt.edit matches 1 if score #part mtg.match matches 321.. run return run function mtgame:arena/finish
execute if score #active mt.maps matches 1 if score #classic mt.edit matches 1 run return run scoreboard players set #restore mt.edit 1
execute if score #active mt.maps matches 2 if score #shaft mt.edit matches 1 if score #part mtg.match matches 321.. run return run function mtgame:arena/finish
execute if score #active mt.maps matches 2 if score #shaft mt.edit matches 1 run return run scoreboard players set #restore mt.edit 2
scoreboard players add #part mtg.match 0
scoreboard players set #budget mtg.match 24
scoreboard players set #changed mtg.match 0
function mtgame:arena/next
