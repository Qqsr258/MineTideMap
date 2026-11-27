execute unless score @s mtg.home_seen = #home_prev mtg.match run scoreboard players set @s mtg.home 0
scoreboard players operation @s mtg.home_seen = #elapsed mtg.match
scoreboard players add @s mtg.home 1
execute if score @s mtg.home matches 40.. run function mtgame:recovery/pulse
