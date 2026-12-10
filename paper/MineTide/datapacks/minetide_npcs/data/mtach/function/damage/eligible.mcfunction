execute unless score #phase mtg.match matches 1 run return 0
execute unless score #practice mtg.match matches 0 run return 0
execute unless entity @s[type=minecraft:player,tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,tag=!mtg.watch,gamemode=!spectator,scores={mtg.rside=1..2}] run return 0
execute unless score @s mtg.round = #round mtg.match run return 0
return 1
