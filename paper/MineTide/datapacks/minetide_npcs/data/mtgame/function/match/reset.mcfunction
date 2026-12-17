execute if score #lock mt.edit matches 1 run return run tellraw @s {"translate":"minetide.ui.editing","fallback":"Map editing in progress","color":"yellow"}
execute if score #phase mtg.match matches 3 run return 0
execute if score #phase mtg.match matches 2 if score #op mtg.match matches 2 run return run function mtgame:match/return_pending
function mtgame:rank/discard
function mtgame:match/start_reset
