data modify storage mtgame:rank top set from storage mtgame:rank_work build
execute if data storage mtgame:rank top.rate[0] run function mtgame:rank/percentage {i:0}
execute if data storage mtgame:rank top.rate[1] run function mtgame:rank/percentage {i:1}
execute if data storage mtgame:rank top.rate[2] run function mtgame:rank/percentage {i:2}
execute if data storage mtgame:rank top.rate[3] run function mtgame:rank/percentage {i:3}
execute if data storage mtgame:rank top.rate[4] run function mtgame:rank/percentage {i:4}
execute if data storage mtgame:rank top.rate[5] run function mtgame:rank/percentage {i:5}
execute if data storage mtgame:rank top.rate[6] run function mtgame:rank/percentage {i:6}
execute if data storage mtgame:rank top.rate[7] run function mtgame:rank/percentage {i:7}
execute if data storage mtgame:rank top.rate[8] run function mtgame:rank/percentage {i:8}
execute if data storage mtgame:rank top.rate[9] run function mtgame:rank/percentage {i:9}
execute if data storage mtgame:rank top.rate[10] run function mtgame:rank/percentage {i:10}
execute if data storage mtgame:rank top.rate[11] run function mtgame:rank/percentage {i:11}
execute if data storage mtgame:rank top.rate[12] run function mtgame:rank/percentage {i:12}
execute if data storage mtgame:rank top.rate[13] run function mtgame:rank/percentage {i:13}
execute if data storage mtgame:rank top.rate[14] run function mtgame:rank/percentage {i:14}
scoreboard players set #rebuild mtg.rank 0
scoreboard players add #generation mtg.rank 1
function mtgame:rank/render
