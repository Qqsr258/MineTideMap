# The leaderboard has already accepted this enemy player kill for the current roster.
execute unless function mtach:player/ensure_round run return 0
scoreboard players operation @s mtach.kills = #delta mtg.rank
execute if score @s mtach.kills matches 15.. run advancement grant @s[advancements={mtach:massacre=false}] only mtach:massacre
