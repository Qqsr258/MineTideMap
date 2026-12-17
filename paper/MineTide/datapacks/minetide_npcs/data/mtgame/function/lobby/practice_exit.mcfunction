scoreboard players set @s mt.exit 0
execute if entity @s[tag=mttut.watching] run return run function mttut:player/stop
execute if entity @s[tag=mtg.editor] run return run function mtgame:editor/leave
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1 if score #practice mtg.match matches 1 if entity @s[tag=mtg.member,tag=mtg.play] run return run function mtgame:match/cancel_start
execute unless score #phase mtg.match matches 1..2 run return run tellraw @s ["",{"translate":"minetide.text.cd63d318d83b","fallback":"目前没有进行中的单人测试。","color":"yellow"}]
execute unless score #practice mtg.match matches 1 run return run tellraw @s ["",{"translate":"minetide.text.aefe73d55fe7","fallback":"此出口仅在单人测试中开放。","color":"yellow"}]
execute unless entity @s[tag=mtg.member,tag=mtg.play] run return run tellraw @s ["",{"translate":"minetide.text.35acd3d66a67","fallback":"只有本次测试的参赛者可以结束测试。","color":"yellow"}]
execute unless score @s mtg.round = #round mtg.match run return 0
tellraw @s ["",{"translate":"minetide.text.555dcba6a3a0","fallback":"已退出单人测试，矿井复原后将返回大厅。","color":"green"}]
function mtgame:match/reset
