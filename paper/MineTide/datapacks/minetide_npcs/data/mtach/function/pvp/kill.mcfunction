# The leaderboard has already accepted this enemy player kill for the current roster.
execute unless function mtach:player/ensure_round run return 0
scoreboard players operation @s mtach.kills = #delta mtg.rank
scoreboard players operation @s mt.best_kill > @s mtach.kills
execute if score @s mtach.kills matches 15.. run tag @s add mtach.earn.massacre
