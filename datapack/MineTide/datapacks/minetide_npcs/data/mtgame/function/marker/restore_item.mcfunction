scoreboard players set #restored mtg.match 0
kill @e[type=minecraft:item_display,tag=mtg.marker_stage,distance=..0.1,limit=1]
summon minecraft:item_display ~ ~ ~ {Tags:["mtg.marker_stage"]}
$data modify entity @e[type=minecraft:item_display,tag=mtg.marker_stage,distance=..0.1,limit=1] item set from storage mtgame:lobby_markers p$(id).item
execute if items entity @e[type=minecraft:item_display,tag=mtg.marker_stage,distance=..0.1,limit=1] contents * if items entity @s hotbar.8 * run function mtgame:marker/move_aside
execute if items entity @e[type=minecraft:item_display,tag=mtg.marker_stage,distance=..0.1,limit=1] contents * store success score #restored mtg.match run item replace entity @s hotbar.8 from entity @e[type=minecraft:item_display,tag=mtg.marker_stage,distance=..0.1,limit=1] contents
kill @e[type=minecraft:item_display,tag=mtg.marker_stage,distance=..0.1,limit=1]
