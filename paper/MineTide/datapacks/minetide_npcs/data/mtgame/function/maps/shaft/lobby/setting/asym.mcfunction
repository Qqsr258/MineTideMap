scoreboard players operation @s mtg.action = @s mt.asym
scoreboard players set @s mt.asym -2147483648
execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless score @s mtg.action matches 0..2 run return run tellraw @s ["",{"translate":"minetide.text.1b611b0fdc1f","fallback":"非对称模式允许 0–2。","color":"red"}]
scoreboard players operation #asym mtg.match = @s mtg.action
execute if score #asym mtg.match matches 0 run tellraw @a[tag=mtg.member] ["",{"translate":"minetide.text.06de74e86a3a","fallback":"非对称模式已设为 ","color":"yellow"},{"translate":"minetide.text.8beedd9bb9fe","fallback":"标准","color":"white"}]
execute if score #asym mtg.match matches 1 run tellraw @a[tag=mtg.member] ["",{"translate":"minetide.text.06de74e86a3a","fallback":"非对称模式已设为 ","color":"yellow"},{"translate":"minetide.shaft.variant.text.14357669fd0d","fallback":"青队强化","color":"aqua"}]
execute if score #asym mtg.match matches 2 run tellraw @a[tag=mtg.member] ["",{"translate":"minetide.text.06de74e86a3a","fallback":"非对称模式已设为 ","color":"yellow"},{"translate":"minetide.text.d0523e06564b","fallback":"橙队强化","color":"gold"}]
function mtgame:lobby/wall/refresh
