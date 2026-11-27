execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless score #goal mtg.match matches 6.. run return 0
scoreboard players operation @s mt.goal = #goal mtg.match
scoreboard players remove @s mt.goal 1
function mtgame:lobby/setting/goal
