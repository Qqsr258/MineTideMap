execute if score #phase mtg.match matches 3 run return 0
scoreboard players reset * mtg.guard
execute as @a[tag=mtg.kitted] run function mtgame:burden/clear
function mtgame:clock/hide
scoreboard players set #phase mtg.match 3
scoreboard players set #match mtn.sys 0
scoreboard players set #op mtg.match 2
execute as @a[tag=mtg.member] run function mtgame:vitals/restore
execute as @a[tag=mtg.member] in minecraft:overworld run tp @s 40.5 140 24.5 180 0
tellraw @a[tag=mtg.member] {"translate":"minetide.text.88fc9017624e","fallback":"正在还原矿井，完成后可重新分队。","color":"yellow"}
function mtgame:arena/prepare
