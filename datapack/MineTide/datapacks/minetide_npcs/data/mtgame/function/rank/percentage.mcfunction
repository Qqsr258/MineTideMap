$execute store result score #wins mtg.rank run data get storage mtgame:rank top.rate[$(i)].wins
$execute store result score #games mtg.rank run data get storage mtgame:rank top.rate[$(i)].games
scoreboard players operation #pct mtg.rank = #wins mtg.rank
execute if score #wins mtg.rank matches ..21474836 run function mtgame:rank/percent_small
execute if score #wins mtg.rank matches 21474837.. run function mtgame:rank/percent_large
$execute store result storage mtgame:rank top.rate[$(i)].pct int 1 run scoreboard players get #pct mtg.rank
data modify storage mtgame:rank_work suffix set value ""
$execute if score #games mtg.rank matches ..999 run function mtgame:rank/suffix with storage mtgame:rank top.rate[$(i)]
$data modify storage mtgame:rank top.rate[$(i)].suffix set from storage mtgame:rank_work suffix
