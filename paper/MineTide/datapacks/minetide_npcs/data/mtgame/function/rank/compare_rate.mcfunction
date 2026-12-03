scoreboard players operation #a mtg.rank = #wins mtg.rank
scoreboard players operation #b mtg.rank = #games mtg.rank
scoreboard players operation #c mtg.rank = #other_wins mtg.rank
scoreboard players operation #d mtg.rank = #other_games mtg.rank
scoreboard players set #reverse mtg.rank 0
return run function mtgame:rank/compare_step
