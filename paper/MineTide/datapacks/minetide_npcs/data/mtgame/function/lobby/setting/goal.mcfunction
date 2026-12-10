scoreboard players operation @s mtg.action = @s mt.goal
scoreboard players set @s mt.goal -2147483648
execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless score @s mtg.action matches 5..100 run return run tellraw @s ["",{"translate":"minetide.text.2a308554aac2","fallback":"获胜所需队库绿宝石允许 5–100。","color":"red"}]
scoreboard players operation #goal mtg.match = @s mtg.action
tellraw @a[tag=mtg.member] ["",{"translate":"minetide.text.bcf9152880da","fallback":"获胜所需队库绿宝石已设为 ","color":"yellow"},{"score":{"name":"#goal","objective":"mtg.match"},"color":"white"}]
function mtgame:lobby/wall/refresh
