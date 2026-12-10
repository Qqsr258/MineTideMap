execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute if entity @s[tag=mtg.play,team=mt_north] run return run tellraw @s ["",{"translate":"minetide.shaft.variant.text.5372b2ef1209","fallback":"你已加入青队。","color":"aqua"}]
function mtgame:lobby/count
execute if score #north_lobby mtg.match matches 4.. run return run tellraw @s ["",{"translate":"minetide.shaft.variant.text.f753159d5156","fallback":"青队已满员。","color":"red"}]
tag @s remove mtg.watch
tag @s add mtg.play
team join mt_north @s
execute at @s run function mtgame:marker/select
scoreboard players operation @s mtg.round = #round mtg.match
tellraw @a[tag=mtg.member] ["",{"selector":"@s"},{"translate":"minetide.shaft.variant.text.d7e43f3af69d","fallback":" 加入青队。","color":"aqua"}]
