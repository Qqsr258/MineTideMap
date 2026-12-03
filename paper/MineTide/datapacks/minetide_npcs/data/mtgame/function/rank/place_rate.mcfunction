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
