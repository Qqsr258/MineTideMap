scoreboard players operation @s mtg.action = @s mt.growth
scoreboard players set @s mt.growth -2147483648
execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless score @s mtg.action matches 1..10 run return run tellraw @s ["",{"translate":"minetide.text.c9d6aa434ad2","fallback":"怪潮成长间隔（分钟）允许 1–10。","color":"red"}]
scoreboard players operation #growth mtg.match = @s mtg.action
tellraw @a[tag=mtg.member] ["",{"translate":"minetide.text.0209a1d2ed7f","fallback":"怪潮成长间隔（分钟）已设为 ","color":"yellow"},{"score":{"name":"#growth","objective":"mtg.match"},"color":"white"}]
function mtgame:lobby/wall/refresh
