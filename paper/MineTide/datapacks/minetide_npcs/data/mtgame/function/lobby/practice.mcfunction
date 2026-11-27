execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 0 run return run tellraw @s ["",{"translate":"minetide.text.4a814da13691","fallback":"本轮已经锁定。请等待返回大厅。","color":"yellow"}]
execute unless entity @s[tag=mtg.play] if entity @a[tag=mtg.play] run return run tellraw @s ["",{"translate":"minetide.text.ae00d9e6e9f4","fallback":"单人测试需要恰好一名参赛者。","color":"red"}]
execute unless entity @s[tag=mtg.play] run function mtgame:lobby/auto
execute if entity @s[tag=mtg.play] run function mtgame:match/practice
execute if score #phase mtg.match matches 1 if score #practice mtg.match matches 1 run tellraw @s ["",{"translate":"minetide.text.e276ef27414b","fallback":"正在单人测试。随时输入 /trigger mt.exit 退出。","color":"yellow"},{"translate":"minetide.text.420e55caebcd","fallback":"[退出测试] ","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.exit"}}]
