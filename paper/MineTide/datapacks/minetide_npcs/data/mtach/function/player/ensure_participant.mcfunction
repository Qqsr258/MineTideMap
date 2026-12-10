execute unless score #phase mtg.match matches 1 run return 0
execute unless score #practice mtg.match matches 0 run return 0
execute unless entity @s[type=minecraft:player,tag=mtg.play,tag=mtg.kitted,tag=!mtg.watch] run return 0
execute unless score @s mtg.round = #round mtg.match run return 0
execute unless score @s mtach.round = #round mtg.match run function mtach:player/new_round
return 1
