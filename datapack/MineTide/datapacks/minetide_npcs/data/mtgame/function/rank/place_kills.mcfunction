execute unless data storage mtgame:rank_work build.kills[0] run return run data modify storage mtgame:rank_work build.kills append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.kills[0].kills
execute if score #kills mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_kills {slot:0}
execute unless data storage mtgame:rank_work build.kills[1] run return run data modify storage mtgame:rank_work build.kills append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.kills[1].kills
execute if score #kills mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_kills {slot:1}
execute unless data storage mtgame:rank_work build.kills[2] run return run data modify storage mtgame:rank_work build.kills append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.kills[2].kills
execute if score #kills mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_kills {slot:2}
execute unless data storage mtgame:rank_work build.kills[3] run return run data modify storage mtgame:rank_work build.kills append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.kills[3].kills
execute if score #kills mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_kills {slot:3}
execute unless data storage mtgame:rank_work build.kills[4] run return run data modify storage mtgame:rank_work build.kills append from storage mtgame:rank_work row
execute store result score #other mtg.rank run data get storage mtgame:rank_work build.kills[4].kills
execute if score #kills mtg.rank > #other mtg.rank run return run function mtgame:rank/insert_kills {slot:4}
