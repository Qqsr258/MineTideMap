execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
function mtgame:lobby/count
execute unless score #north_lobby mtg.match matches 1..4 run return run tellraw @s ["",{"translate":"minetide.shaft.variant.text.3123d8075433","fallback":"正式对局需要青队、橙队各有 1–4 位在线参赛者。","color":"red"}]
execute unless score #east_lobby mtg.match matches 1..4 run return run tellraw @s ["",{"translate":"minetide.shaft.variant.text.3123d8075433","fallback":"正式对局需要青队、橙队各有 1–4 位在线参赛者。","color":"red"}]
function mtgame:match/start
