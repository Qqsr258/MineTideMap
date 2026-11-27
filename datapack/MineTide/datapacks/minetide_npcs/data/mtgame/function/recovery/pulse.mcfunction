scoreboard players set @s mtg.home 0
scoreboard players set @s mtg.home_heal 1
advancement grant @s only mtgame:recovery/pulse
advancement revoke @s only mtgame:recovery/pulse
execute if score @s mtg.home_heal matches 1 run function mtgame:recovery/vanilla
