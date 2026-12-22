execute unless entity @s[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator] run return 0
execute unless score #active mt.maps matches 4 run return 0
execute unless score #phase mtg.match matches 1 run return 0
execute unless score @s mtg.heat = #elapsed mtg.match run function mtgame:maps/reactor/hazard/scald
