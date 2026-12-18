execute if loaded 46 140 34 unless block 46 140 34 minecraft:chiseled_tuff_bricks run setblock 46 140 34 minecraft:chiseled_tuff_bricks
execute if loaded 46 141 34 unless block 46 141 34 minecraft:polished_blackstone_button run setblock 46 141 34 minecraft:polished_blackstone_button[face=floor,facing=north]
execute if score #active mt.maps matches 2 run return run function mtgame:maps/shaft/lobby/tick
return run function mtgame:maps/classic/lobby/tick
