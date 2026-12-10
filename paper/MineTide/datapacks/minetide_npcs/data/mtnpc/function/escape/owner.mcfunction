scoreboard players set #escape_side mtn.sys 0
execute on origin if entity @s[type=minecraft:player,tag=mtg.play,gamemode=!spectator,team=mt_north] run scoreboard players set #escape_side mtn.sys 1
execute on origin if entity @s[type=minecraft:player,tag=mtg.play,gamemode=!spectator,team=mt_east] run scoreboard players set #escape_side mtn.sys 2
