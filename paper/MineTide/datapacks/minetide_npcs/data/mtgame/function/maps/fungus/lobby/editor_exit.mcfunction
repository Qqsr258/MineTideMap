execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless entity @s[tag=mtg.member,tag=mtg.was_creative] run return 0
function mtgame:lobby/return
effect clear @s minecraft:saturation
gamemode creative @s
tag @s remove mtg.member
tag @s remove mtg.was_creative
execute in minecraft:overworld run tp @s 55.5 77 140.5 180 0
execute in minecraft:overworld run spawnpoint @s 55 77 140
