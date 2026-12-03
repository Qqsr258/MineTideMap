execute unless data storage mtgame:rank_work build.wins[0] run return run data modify storage mtgame:rank_work build.wins append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.wins[0].wins
execute if score #wins mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_wins {slot:0}
execute unless data storage mtgame:rank_work build.wins[1] run return run data modify storage mtgame:rank_work build.wins append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.wins[1].wins
execute if score #wins mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_wins {slot:1}
execute unless data storage mtgame:rank_work build.wins[2] run return run data modify storage mtgame:rank_work build.wins append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.wins[2].wins
execute if score #wins mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_wins {slot:2}
execute unless data storage mtgame:rank_work build.wins[3] run return run data modify storage mtgame:rank_work build.wins append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.wins[3].wins
execute if score #wins mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_wins {slot:3}
execute unless data storage mtgame:rank_work build.wins[4] run return run data modify storage mtgame:rank_work build.wins append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.wins[4].wins
execute if score #wins mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_wins {slot:4}
