execute unless dimension minecraft:overworld run return 0
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute unless function mtgate:gate/nb/valid run return run function mtgate:feedback/obstructed
execute if score #nb mt.gate matches 1 run return 0
execute if score #nb mtg.beat = #clock mtg.sys run return 0
execute unless function mtgate:tool/spend run return 0
return run function mtgate:gate/nb/switch_1
