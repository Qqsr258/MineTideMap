execute as @e[type=interaction,tag=hall.home] at @s positioned ~ ~0.65 ~ run kill @e[tag=hub,type=text_display,distance=..0.1]
kill @e[tag=hall.home,type=interaction]
execute as @e[type=interaction,tag=hall.awards] at @s positioned ~ ~0.65 ~ run kill @e[tag=hub,type=text_display,distance=..0.1]
kill @e[tag=hall.awards,type=interaction]
execute as @e[type=interaction,tag=hall.profile] at @s positioned ~ ~0.65 ~ run kill @e[tag=hub,type=text_display,distance=..0.1]
kill @e[tag=hall.profile,type=interaction]
fill 78 150 9 80 151 11 air replace iron_block
fill 76 150 4 76 151 4 iron_block
execute positioned 79.5 154 10.5 as @e[tag=station,type=item_display,distance=..0.2] run tag @s add hub.medal0
data merge entity @e[tag=hub.medal0,limit=1] {item:{id:"minecraft:iron_helmet",count:1},transformation:{scale:[1.35f,1.35f,1.35f]}}
tp @e[tag=hub.medal0] 76.5 152.84 4.5 0 0
tp @e[tag=mtg.rank_wins] 79.5 151.62 6.1 0 0
data merge entity @e[tag=mtg.rank_wins,limit=1] {background:-586804713,shadow:1b,line_width:260}
fill 86 150 9 88 152 11 air replace gold_block
fill 84 150 4 84 152 4 gold_block
execute positioned 87.5 155 10.5 as @e[tag=station,type=item_display,distance=..0.2] run tag @s add hub.medal1
data merge entity @e[tag=hub.medal1,limit=1] {item:{id:"minecraft:golden_helmet",count:1},transformation:{scale:[1.35f,1.35f,1.35f]}}
tp @e[tag=hub.medal1] 84.5 153.84 4.5 0 0
tp @e[tag=mtg.rank_rate] 87.5 151.62 6.1 0 0
data merge entity @e[tag=mtg.rank_rate,limit=1] {background:-586804713,shadow:1b,line_width:260}
fill 94 150 9 96 150 11 air replace copper_block
fill 92 150 4 92 150 4 copper_block
execute positioned 95.5 153 10.5 as @e[tag=station,type=item_display,distance=..0.2] run tag @s add hub.medal2
data merge entity @e[tag=hub.medal2,limit=1] {item:{id:"minecraft:leather_helmet",count:1},transformation:{scale:[1.35f,1.35f,1.35f]}}
tp @e[tag=hub.medal2] 92.5 151.84 4.5 0 0
tp @e[tag=mtg.rank_kills] 95.5 151.62 6.1 0 0
data merge entity @e[tag=mtg.rank_kills,limit=1] {background:-586804713,shadow:1b,line_width:260}
execute if score #choice mt.maps matches 1 run function mtstation:frame/1
execute if score #choice mt.maps matches 2 run function mtstation:frame/2
execute if score #choice mt.maps matches 4 run function mtstation:frame/3
execute if score #choice mt.maps matches 5 run function mtstation:frame/4
execute if score #choice mt.maps matches 6 run function mtstation:frame/5
execute if score #choice mt.maps matches 7 run function mtstation:frame/6
function mtgame:rank/render
scoreboard players set #hubui mtg.match 1
