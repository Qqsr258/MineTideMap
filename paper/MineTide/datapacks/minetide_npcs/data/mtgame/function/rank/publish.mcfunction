data modify storage mtgame:rank top set from storage mtgame:rank_work build
execute if data storage mtgame:rank top.rate[0] run function mtgame:rank/percentage {i:0}
execute if data storage mtgame:rank top.rate[1] run function mtgame:rank/percentage {i:1}
execute if data storage mtgame:rank top.rate[2] run function mtgame:rank/percentage {i:2}
execute if data storage mtgame:rank top.rate[3] run function mtgame:rank/percentage {i:3}
execute if data storage mtgame:rank top.rate[4] run function mtgame:rank/percentage {i:4}
scoreboard players set #rebuild mtg.rank 0
scoreboard players add #generation mtg.rank 1
function mtgame:rank/render
