execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute store result score #shuffle_size mtg.match if entity @a[tag=mtg.member,tag=!mtg.watch]
execute if score #shuffle_size mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.45422b28f3b6","fallback":"没有可分队的大厅玩家。","color":"yellow"}]
execute if score #shuffle_size mtg.match matches 9.. run return run tellraw @s ["",{"translate":"minetide.text.cda9b50eb841","fallback":"随机分队最多支持八人。请先让多余的玩家选择观战。","color":"yellow"}]
execute store result score #shuffle_side mtg.match run random value 0..1
execute as @a[tag=mtg.member,tag=!mtg.watch,sort=random] run function mtgame:lobby/shuffle_assign
function mtgame:lobby/count
