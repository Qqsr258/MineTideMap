execute unless score #cleared mt.maps matches 1 run function mtengine:clear
execute if score #rim mt.maps matches 1 if score #part mtg.match matches ..399 run return run scoreboard players set #restore mt.edit 4
execute if score #rim mt.maps matches 1 run scoreboard players set #part mtg.match 0
scoreboard players set #rim mt.maps 0
execute if score #build mt.maps matches 3 if score #part mtg.match matches 400.. run return run function mtengine:commit
execute if score #build mt.maps matches 3 run return run scoreboard players set #restore mt.edit 3
execute if score #build mt.maps matches 1 if score #classic mt.edit matches 1 if score #part mtg.match matches 321.. run return run function mtengine:commit
execute if score #build mt.maps matches 1 if score #classic mt.edit matches 1 run return run scoreboard players set #restore mt.edit 1
execute if score #build mt.maps matches 2 if score #shaft mt.edit matches 1 if score #part mtg.match matches 321.. run return run function mtengine:commit
execute if score #build mt.maps matches 2 if score #shaft mt.edit matches 1 run return run scoreboard players set #restore mt.edit 2
scoreboard players set #budget mtg.match 24
execute if score #op mtg.match matches 1 if score #countdown mtg.match matches 1.. run scoreboard players set #budget mtg.match 8
scoreboard players set #changed mtg.match 0
function mtengine:build_next
