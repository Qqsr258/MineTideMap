execute unless score #phase mtg.match matches 1 run return 0
execute if score #north mtn.emerald >= #goal mtg.match run return run function mtgame:match/win_north
execute if score #east mtn.emerald >= #goal mtg.match run return run function mtgame:match/win_east
