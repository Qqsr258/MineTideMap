effect clear @s minecraft:saturation
gamemode spectator @s
execute in minecraft:overworld run tp @s 40.5 81 88.5 180 12
tellraw @s ["",{"translate":"minetide.text.c7853f2096b0","fallback":"正在观战。","color":"aqua"},{"translate":"minetide.text.51390f4994e0","fallback":"[回大厅等候] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 9"}}]
