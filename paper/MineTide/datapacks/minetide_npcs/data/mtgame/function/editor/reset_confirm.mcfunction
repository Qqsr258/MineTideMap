execute unless score #phase mtg.match matches 0 run return run tellraw @s {"text":"请在对局空闲时执行恢复原图。","color":"red"}
tag @s add mtg.editor
scoreboard players set #clear_edits mtg.match 1
scoreboard players operation #next mt.maps = #active mt.maps
scoreboard players set #op mtg.match 3
function mtgame:arena/prepare
function mtengine:request
tellraw @s {"text":"已清除手改方块记录，正在重新构建初始地图...","color":"green"}
