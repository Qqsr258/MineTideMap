execute unless score #active mt.maps matches 3 run return run advancement revoke @s only mtgate:touch/reactor_valve_nw
advancement revoke @s only mtgate:touch/reactor_valve_nw
execute unless score #phase mtg.match matches 1 run return 0
execute unless entity @s[type=minecraft:player,tag=mtg.play,gamemode=!spectator] run return 0
execute positioned 46.5 74.5 59.5 unless entity @s[distance=..5.5] run return 0
execute unless block 46 74 59 minecraft:lodestone run return 0
return run function mtgame:maps/reactor/hazard/valve_trigger
