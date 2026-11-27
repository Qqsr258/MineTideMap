execute if score #north mtn.emerald > #east mtn.emerald run return run function mtgame:match/win_north
execute if score #east mtn.emerald > #north mtn.emerald run return run function mtgame:match/win_east
function mtgame:match/draw
