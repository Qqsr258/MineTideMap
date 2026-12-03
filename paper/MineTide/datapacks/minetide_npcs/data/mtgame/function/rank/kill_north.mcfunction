advancement revoke @s only mtgame:rank/kill_north
execute unless score #phase mtg.match matches 1 run return 0
execute unless score #practice mtg.match matches 0 run return 0
data modify storage mtgame:rank_work attacker.uuid set from entity @s UUID
function mtgame:rank/credit with storage mtgame:rank_work attacker
