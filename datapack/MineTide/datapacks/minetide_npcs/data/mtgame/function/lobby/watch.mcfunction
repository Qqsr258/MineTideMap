execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute if score #phase mtg.match matches 2.. run return run tellraw @s ["",{"translate":"minetide.text.61932d0665cf","fallback":"正在结算，请稍候。","color":"yellow"}]
execute if score #phase mtg.match matches 1 if entity @s[tag=mtg.play] run return run tellraw @s ["",{"translate":"minetide.text.627c8794dd06","fallback":"参赛者请在本局结束后切换观战。","color":"red"}]
function mtgame:lobby/return
tag @s add mtg.watch
execute if score #phase mtg.match matches 1 run return run function mtgame:lobby/view
tellraw @s ["",{"translate":"minetide.text.188dffd20f46","fallback":"已选择观战，开局后进入中央矿井。","color":"aqua"},{"translate":"minetide.text.d7e4489c92a7","fallback":"[重新选队] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.menu set 1"}}]
