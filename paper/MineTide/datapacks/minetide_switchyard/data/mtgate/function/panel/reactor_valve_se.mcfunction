execute unless score #active mt.maps matches 3 run return run advancement revoke @s only mtgate:touch/reactor_valve_se
advancement revoke @s only mtgate:touch/reactor_valve_se
execute unless score #phase mtg.match matches 1 run return 0
execute unless entity @s[type=minecraft:player,tag=mtg.play,gamemode=!spectator] run return 0
execute positioned 81.5 74.5 68.5 unless entity @s[distance=..5.5] run return 0
execute unless block 81 74 68 minecraft:lodestone run return 0
return run function mtgame:maps/reactor/hazard/valve_trigger
