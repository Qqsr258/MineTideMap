execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute if score #phase mtg.match matches 1.. if entity @s[tag=mtg.play] run return run tellraw @s ["",{"translate":"minetide.text.3794e308dc30","fallback":"你正在参加本局。","color":"red"}]
function mtgame:lobby/return
function mtgame:lobby/menu
