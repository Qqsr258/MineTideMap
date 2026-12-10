execute if score #saved_wins mtg.rank matches 1.. run advancement grant @s[advancements={mtach:first_win=false}] only mtach:first_win
execute if score #saved_wins mtg.rank matches 5.. run advancement grant @s[advancements={mtach:apprentice=false}] only mtach:apprentice
execute if score #saved_wins mtg.rank matches 10.. run advancement grant @s[advancements={mtach:intermediate_miner=false}] only mtach:intermediate_miner
execute if score #saved_wins mtg.rank matches 50.. run advancement grant @s[advancements={mtach:master_miner=false}] only mtach:master_miner
