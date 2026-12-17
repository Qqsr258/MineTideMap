execute unless data storage mtgame:rank_work build.rate[0] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[0].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[0].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:0}
execute unless data storage mtgame:rank_work build.rate[1] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[1].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[1].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:1}
execute unless data storage mtgame:rank_work build.rate[2] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[2].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[2].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:2}
execute unless data storage mtgame:rank_work build.rate[3] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[3].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[3].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:3}
execute unless data storage mtgame:rank_work build.rate[4] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[4].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[4].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:4}
execute unless data storage mtgame:rank_work build.rate[5] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[5].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[5].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:5}
execute unless data storage mtgame:rank_work build.rate[6] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[6].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[6].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:6}
execute unless data storage mtgame:rank_work build.rate[7] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[7].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[7].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:7}
execute unless data storage mtgame:rank_work build.rate[8] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[8].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[8].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:8}
execute unless data storage mtgame:rank_work build.rate[9] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[9].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[9].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:9}
execute unless data storage mtgame:rank_work build.rate[10] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[10].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[10].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:10}
execute unless data storage mtgame:rank_work build.rate[11] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[11].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[11].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:11}
execute unless data storage mtgame:rank_work build.rate[12] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[12].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[12].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:12}
execute unless data storage mtgame:rank_work build.rate[13] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[13].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[13].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:13}
execute unless data storage mtgame:rank_work build.rate[14] run return run data modify storage mtgame:rank_work build.rate append from storage mtgame:rank_work row
execute store result score #other_wins mtg.rank run data get storage mtgame:rank_work build.rate[14].wins
execute store result score #other_games mtg.rank run data get storage mtgame:rank_work build.rate[14].games
execute store result score #better mtg.rank run function mtgame:rank/compare_rate
execute if score #better mtg.rank matches 1 run return run function mtgame:rank/insert_rate {slot:14}
