execute unless entity @s[tag=mtg.member] run return run function mtgame:lobby/invite
execute unless score #phase mtg.match matches 1..2 run return run tellraw @s ["",{"translate":"minetide.text.630104d146da","fallback":"当前没有可以重置的对局。","color":"yellow"}]
execute unless score @s mtg.confirm matches 1.. run return run tellraw @s ["",{"translate":"minetide.text.4c18630eb27e","fallback":"请先选择重置本局，再于 10 秒内确认。","color":"red"}]
scoreboard players set @s mtg.confirm 0
function mtgame:match/reset
