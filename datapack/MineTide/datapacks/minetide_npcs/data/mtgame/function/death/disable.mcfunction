execute if score #saved_mob_loot mtg.match matches 1 run gamerule doMobLoot true
execute if score #saved_mob_loot mtg.match matches 0 run gamerule doMobLoot false
scoreboard players reset #saved_mob_loot mtg.match
execute unless score #death_rules mtg.match matches 1 run return 0
execute if score #keepInventory mtg.match matches 0 run gamerule keepInventory false
execute if score #doImmediateRespawn mtg.match matches 0 run gamerule doImmediateRespawn false
scoreboard players reset #death_rules mtg.match
