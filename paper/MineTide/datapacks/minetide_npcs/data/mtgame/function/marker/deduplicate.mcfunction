execute store result score #markers mtg.match run clear @s *[minecraft:custom_data~{PublicBukkitValues:{"minetideshop:team_marker":1b}}] 0
execute if score #markers mtg.match matches 2.. at @s run function mtgame:marker/repair
