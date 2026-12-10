execute store result score #old mta.hit run attribute @s minecraft:max_health get 1000
scoreboard players set #abs mta.hit 0
scoreboard players operation #abs mta.hit += @s mta.astat
scoreboard players operation #abs mta.hit *= #hundred mta.hit
scoreboard players operation #old mta.hit += #abs mta.hit
scoreboard players operation #old mta.hit < #stat mta.hit
