# An interrupted game is discarded. Rebuild this dimension once before returning players.
scoreboard players set #build mt.maps 0
scoreboard players set #departed mtg.match 0
scoreboard players set #repair mt.edit 1
function mtgame:rank/discard
function mtgame:match/start_reset
