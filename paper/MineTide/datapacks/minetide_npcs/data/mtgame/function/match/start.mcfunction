execute if score #lock mt.edit matches 1 run return run tellraw @s {"translate":"minetide.ui.editing","fallback":"Map editing in progress","color":"yellow"}
execute unless score #phase mtg.match matches 0 run return 0
function mtgame:match/roster
execute if entity @a[tag=mtg.play,tag=mtg.member,tag=!mtg.watch,tag=mtg.unready] run return run tellraw @s [{"text":"等待准备 / Not ready: ","color":"yellow"},{"selector":"@a[tag=mtg.play,tag=mtg.member,tag=!mtg.watch,tag=mtg.unready]"}]
execute unless score #north mtg.match matches 1..4 run return run tellraw @a[tag=mtg.member] {"translate":"minetide.text.7ede186ce807","fallback":"正式局需要两队各有 1 至 4 名玩家。","color":"yellow"}
execute unless score #east mtg.match matches 1..4 run return run tellraw @a[tag=mtg.member] {"translate":"minetide.text.7ede186ce807","fallback":"正式局需要两队各有 1 至 4 名玩家。","color":"yellow"}
scoreboard players set #practice mtg.match 0
scoreboard players set #countdown mtg.match 100
title @a[tag=mtg.member] times 0 25 0
scoreboard players set #op mtg.match 1
function mtmaps:select_round
function mtgame:arena/prepare
function mtengine:request
title @a[tag=mtg.member] actionbar {"translate":"minetide.text.fa19e85259e3","fallback":"正在准备矿井","color":"aqua"}
