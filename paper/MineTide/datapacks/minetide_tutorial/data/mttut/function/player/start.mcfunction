execute if score #phase mtg.match matches 1..2 if entity @s[tag=mtg.play] run return run tellraw @s {"text":"你正在参加当前对局，请在对局结束后观看教学。","color":"yellow"}
execute unless entity @s[tag=mtg.member] run function mtgame:lobby/enroll
execute unless score #built mttut.s matches 1 in minecraft:overworld run function mttut:stage/build
execute if entity @s[tag=mtg.editor] run tag @s remove mtg.editor
execute at @s run function mtgame:marker/release
tag @s remove mtg.play
tag @s remove mtg.watch
tag @s add mttut.watching
scoreboard players set @s mttut.s 0
scoreboard players set @s mttut.sneak 0
scoreboard players enable @s mt.exit
execute unless score #active mttut.s matches 1 in minecraft:overworld run function mttut:director/begin
function mttut:player/relatch
title @s times 6 70 10
title @s actionbar {"text":"按住潜行键或输入 /trigger mt.exit 可退出教学","color":"gray"}
playsound minecraft:block.amethyst_block.chime player @s ~ ~ ~ 0.8 1.1
