execute if score #countdown mtg.match matches 1.. run return 0
execute if entity @a[tag=mtg.preparing,tag=mtg.play,nbt=!{foodLevel:20,foodSaturationLevel:0.0f}] run return 0
execute as @a[tag=mtg.member,tag=mtg.play] run function mtgame:vitals/ready
function mtgate:match/reset
function mtgame:ore/start
function mtnpc:market/start_round
scoreboard players set #asym_round mtg.match 0
execute if score #asym mtg.match matches 1..2 run scoreboard players operation #asym_round mtg.match = #asym mtg.match
execute if score #asym_round mtg.match matches 1 run scoreboard players set #north mtn.speed 1
execute if score #asym_round mtg.match matches 2 run scoreboard players set #east mtn.speed 1
function mtgame:death/enable
scoreboard players add #round mtg.match 1
execute store result storage mtach:match round int 1 run scoreboard players get #round mtg.match
scoreboard players set #elapsed mtg.match 0
function mtgame:recovery/reset
scoreboard players set #winner mtg.match -1
scoreboard players set #factor mtg.match 1200
scoreboard players operation #deadline mtg.match = #limit mtg.match
scoreboard players operation #deadline mtg.match *= #factor mtg.match
scoreboard players set #phase mtg.match 1
execute as @a[tag=mtg.member,tag=mtg.play] at @s run function mtgame:kit/enter
function mtnpc:perks/refresh
execute if score #practice mtg.match matches 0 run function mtgame:rank/begin
function mtgame:clock/start
title @a[tag=mtg.member] reset
title @a[tag=mtg.member] title {"translate":"minetide.text.d295872179b1","fallback":"矿井开工","color":"gold"}
execute if score #practice mtg.match matches 1 run tellraw @a[tag=mtg.member] {"translate":"minetide.text.7597be960176","fallback":"单人测试中。输入 /trigger mt.exit 可退出测试并重置地图。","color":"yellow"}
execute if score #practice mtg.match matches 0 run tellraw @a[tag=mtg.member,tag=mtg.play] {"translate":"minetide.surrender.hint","fallback":"输入 /surrender 或丢弃第 9 格队伍染料可发起投降投票。","color":"gray"}
