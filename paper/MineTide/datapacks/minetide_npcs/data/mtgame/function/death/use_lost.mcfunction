scoreboard players add #lost_uses mtg.match 1
execute store result storage mtgame:gear_risk item.components."minecraft:custom_data".mtg_lost_enchants int 1 run scoreboard players get #lost_uses mtg.match
return 1
