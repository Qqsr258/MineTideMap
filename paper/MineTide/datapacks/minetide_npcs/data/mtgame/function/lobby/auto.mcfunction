execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
function mtgame:lobby/count
execute if entity @s[tag=mtg.play,team=mt_north] run scoreboard players remove #north_lobby mtg.match 1
execute if entity @s[tag=mtg.play,team=mt_east] run scoreboard players remove #east_lobby mtg.match 1
execute if score #east_lobby mtg.match < #north_lobby mtg.match run return run function mtgame:lobby/team/east
execute if score #east_lobby mtg.match = #north_lobby mtg.match store result score #pick mtg.match run random value 0..1
execute if score #east_lobby mtg.match = #north_lobby mtg.match if score #pick mtg.match matches 1 run return run function mtgame:lobby/team/east
function mtgame:lobby/team/north
