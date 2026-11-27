execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute if entity @s[tag=mtg.play,team=mt_east] run return run tellraw @s ["",{"translate":"minetide.text.96ed78e49a96","fallback":"你已加入东翼。","color":"gold"}]
function mtgame:lobby/count
execute if score #east_lobby mtg.match matches 4.. run return run tellraw @s ["",{"translate":"minetide.text.4f9f2be3ecd8","fallback":"东翼已满员。","color":"red"}]
tag @s remove mtg.watch
tag @s add mtg.play
team join mt_east @s
execute at @s run function mtgame:marker/select
scoreboard players operation @s mtg.round = #round mtg.match
tellraw @a[tag=mtg.member] ["",{"selector":"@s"},{"translate":"minetide.text.85ea075baba8","fallback":" 加入东翼。","color":"gold"}]
