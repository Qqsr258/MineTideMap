execute store success score #carry mtg.rank if score #rem mtg.rank >= #gap mtg.rank
execute if score #carry mtg.rank matches 1 run scoreboard players add #pct mtg.rank 1
execute if score #carry mtg.rank matches 1 run scoreboard players operation #rem mtg.rank -= #gap mtg.rank
execute if score #carry mtg.rank matches 0 run scoreboard players operation #rem mtg.rank += #wins mtg.rank
