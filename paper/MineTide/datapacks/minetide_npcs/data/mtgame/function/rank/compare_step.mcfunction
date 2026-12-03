scoreboard players operation #q1 mtg.rank = #a mtg.rank
scoreboard players operation #q1 mtg.rank /= #b mtg.rank
scoreboard players operation #q2 mtg.rank = #c mtg.rank
scoreboard players operation #q2 mtg.rank /= #d mtg.rank
execute if score #q1 mtg.rank > #q2 mtg.rank if score #reverse mtg.rank matches 0 run return 1
execute if score #q1 mtg.rank < #q2 mtg.rank if score #reverse mtg.rank matches 1 run return 1
execute unless score #q1 mtg.rank = #q2 mtg.rank run return 0
scoreboard players operation #a mtg.rank %= #b mtg.rank
scoreboard players operation #c mtg.rank %= #d mtg.rank
execute if score #a mtg.rank matches 1.. if score #c mtg.rank matches 0 if score #reverse mtg.rank matches 0 run return 1
execute if score #c mtg.rank matches 1.. if score #a mtg.rank matches 0 if score #reverse mtg.rank matches 1 run return 1
execute if score #a mtg.rank matches 0 run return 0
execute if score #c mtg.rank matches 0 run return 0
scoreboard players operation #a mtg.rank >< #b mtg.rank
scoreboard players operation #c mtg.rank >< #d mtg.rank
scoreboard players add #reverse mtg.rank 1
scoreboard players operation #reverse mtg.rank %= #two mtg.match
return run function mtgame:rank/compare_step
