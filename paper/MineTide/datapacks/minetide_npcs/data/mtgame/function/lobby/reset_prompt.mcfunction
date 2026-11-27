execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 1..2 run return run tellraw @s ["",{"translate":"minetide.text.630104d146da","fallback":"当前没有可以重置的对局。","color":"yellow"}]
scoreboard players set @s mtg.confirm 200
tellraw @s ["",{"translate":"minetide.text.990f9e501cf1","fallback":"重置将结束本局，并将所有参赛者送回大厅。请在 10 秒内确认。","color":"red"},{"translate":"minetide.text.a94fbf377036","fallback":"[确认重置] ","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 14"}}]
