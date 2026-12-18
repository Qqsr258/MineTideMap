execute if score #build mt.maps matches 4 if score #part mtg.match matches 378.. run return run function mtengine:commit
execute if score #build mt.maps matches 5 if score #part mtg.match matches 144.. run return run function mtengine:commit
execute if score #build mt.maps matches 6 if score #part mtg.match matches 178.. run return run function mtengine:commit
execute if score #build mt.maps matches 1 if score #part mtg.match matches 2085.. run return run function mtengine:commit
execute if score #build mt.maps matches 2 if score #part mtg.match matches 1900.. run return run function mtengine:commit
execute store result storage mtgame:reset cursor.part int 1 run scoreboard players get #part mtg.match
function mtengine:dispatch with storage mtgame:reset cursor
execute if score #build mt.maps matches 4..6 run scoreboard players add #part mtg.match 1
scoreboard players remove #budget mtg.match 1
execute if score #budget mtg.match matches 1.. if score #changed mtg.match matches ..4095 run function mtengine:build_next
