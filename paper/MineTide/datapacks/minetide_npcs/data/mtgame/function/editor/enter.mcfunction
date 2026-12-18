execute unless entity @s[tag=mtg.member] run function mtgame:lobby/enroll
execute if entity @s[tag=mttut.watching] run function mttut:player/stop
execute if score #phase mtg.match matches 1..2 run return run tellraw @s ["",{"text":"当前对局或单人测试进行中，请先退出或重置后再进入地图预览编辑。","color":"yellow"},{"text":" [退出单人测试]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.exit"}}]
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1..2 run return run tellraw @s {"text":"矿井正在开局或复原中，请稍候。","color":"yellow"}
execute at @s run function mtgame:marker/release
tag @s remove mtg.play
tag @s remove mtg.watch
tag @s add mtg.editor
team join mt_neutral @s
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 3 run return run tellraw @s {"text":"正在构建目标地图，完成后将自动把你传入赛场...","color":"aqua"}
scoreboard players operation #next mt.maps = #choice mt.maps
execute unless score #next mt.maps matches 1..16 run scoreboard players operation #next mt.maps = #active mt.maps
execute unless score #next mt.maps matches 1..16 run scoreboard players set #next mt.maps 1
execute if score #next mt.maps = #active mt.maps run scoreboard players set #apply_edits mtg.match 1
execute if score #next mt.maps = #active mt.maps run return run function mtgame:editor/arrive
scoreboard players set #op mtg.match 3
function mtgame:arena/prepare
function mtengine:request
title @s actionbar {"text":"正在加载所选地图，请稍候...","color":"aqua"}
tellraw @s {"text":"正在为你构建所选地图，几秒后将自动进入预览与编辑模式...","color":"aqua"}
