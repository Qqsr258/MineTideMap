data modify storage mtgame:rank_work entry set from storage mtgame:rank journal.roster[0]
data modify storage mtgame:rank_work uuid.a set from storage mtgame:rank_work entry.uuid[0]
data modify storage mtgame:rank_work uuid.b set from storage mtgame:rank_work entry.uuid[1]
data modify storage mtgame:rank_work uuid.c set from storage mtgame:rank_work entry.uuid[2]
data modify storage mtgame:rank_work uuid.d set from storage mtgame:rank_work entry.uuid[3]
function mtgame:rank/lookup with storage mtgame:rank_work uuid
function mtgame:rank/commit with storage mtgame:rank_work index
data remove storage mtgame:rank journal.roster[0]
execute if data storage mtgame:rank journal.roster[0] run function mtgame:rank/settle_next
