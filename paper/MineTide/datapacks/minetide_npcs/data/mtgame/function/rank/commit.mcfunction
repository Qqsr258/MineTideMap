$data modify storage mtgame:rank records[$(i)].name set from storage mtgame:rank_work entry.name
$execute store result score #games mtg.rank run data get storage mtgame:rank records[$(i)].games
$execute store result score #wins mtg.rank run data get storage mtgame:rank records[$(i)].wins
$execute store result score #kills mtg.rank run data get storage mtgame:rank records[$(i)].kills
execute store result score #side mtg.rank run data get storage mtgame:rank_work entry.side
execute store result score #delta mtg.rank run data get storage mtgame:rank_work entry.kills
scoreboard players add #games mtg.rank 1
execute if score #side mtg.rank = #winner mtg.match run scoreboard players add #wins mtg.rank 1
scoreboard players operation #kills mtg.rank += #delta mtg.rank
$execute store result storage mtgame:rank records[$(i)].games int 1 run scoreboard players get #games mtg.rank
$execute store result storage mtgame:rank records[$(i)].wins int 1 run scoreboard players get #wins mtg.rank
$execute store result storage mtgame:rank records[$(i)].kills int 1 run scoreboard players get #kills mtg.rank
execute if score #side mtg.rank = #winner mtg.match run function mtach:pvp/win_committed with storage mtgame:rank_work entry
