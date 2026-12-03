data modify storage mtgame:rank_work build set value {wins:[],rate:[],kills:[]}
scoreboard players set #cursor mtg.rank 0
execute store result score #size mtg.rank run data get storage mtgame:rank records
scoreboard players set #rebuild mtg.rank 1
