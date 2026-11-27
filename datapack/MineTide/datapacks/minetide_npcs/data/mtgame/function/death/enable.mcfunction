execute unless score #saved_mob_loot mtg.match matches 0..1 store result score #saved_mob_loot mtg.match run gamerule doMobLoot
gamerule doMobLoot false
execute if score #death_rules mtg.match matches 1 run return 0
execute store result score #keepInventory mtg.match run gamerule keepInventory
execute store result score #doImmediateRespawn mtg.match run gamerule doImmediateRespawn
gamerule keepInventory true
gamerule doImmediateRespawn true
scoreboard players set #death_rules mtg.match 1
