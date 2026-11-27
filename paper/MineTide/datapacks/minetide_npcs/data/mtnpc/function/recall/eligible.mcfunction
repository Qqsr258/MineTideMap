execute unless score #phase mtg.match matches 1 run return 0
execute unless score @s mtg.round = #round mtg.match run return 0
execute unless dimension minecraft:overworld run return 0
execute unless entity @s[tag=mtg.member,tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator,gamemode=!creative,scores={mtg.deaths=0,mtn.id=1..}] run return 0
execute unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
return 1
