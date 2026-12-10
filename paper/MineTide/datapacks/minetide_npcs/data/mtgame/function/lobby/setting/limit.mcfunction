scoreboard players operation @s mtg.action = @s mt.limit
scoreboard players set @s mt.limit -2147483648
execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless score @s mtg.action matches 0..60 run return run tellraw @s ["",{"translate":"minetide.text.fa2adc9c5c4c","fallback":"时限（分钟）允许 0–60。","color":"red"}]
scoreboard players operation #limit mtg.match = @s mtg.action
tellraw @a[tag=mtg.member] ["",{"translate":"minetide.text.7878e9ae3c19","fallback":"时限（分钟）已设为 ","color":"yellow"},{"score":{"name":"#limit","objective":"mtg.match"},"color":"white"}]
function mtgame:lobby/wall/refresh
