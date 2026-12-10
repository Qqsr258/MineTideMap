scoreboard players operation @s mtg.action = @s mt.wavegap
scoreboard players set @s mt.wavegap -2147483648
execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless score @s mtg.action matches 1..300 run return run tellraw @s ["",{"translate":"minetide.text.eecb89b7672e","fallback":"怪潮间隔（秒）允许 1–300。","color":"red"}]
scoreboard players operation #wavegap mtg.match = @s mtg.action
tellraw @a[tag=mtg.member] ["",{"translate":"minetide.text.5ae1866c7cd4","fallback":"怪潮间隔（秒）已设为 ","color":"yellow"},{"score":{"name":"#wavegap","objective":"mtg.match"},"color":"white"}]
function mtgame:lobby/wall/refresh
