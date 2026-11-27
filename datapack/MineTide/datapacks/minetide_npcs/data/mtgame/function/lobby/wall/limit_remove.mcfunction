execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless score #limit mtg.match matches 1.. run return 0
scoreboard players operation @s mt.limit = #limit mtg.match
scoreboard players remove @s mt.limit 1
function mtgame:lobby/setting/limit
