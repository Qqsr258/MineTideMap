scoreboard players set #phase mtg.match 2
scoreboard players set #result mtg.match 200
scoreboard players reset * mtg.guard
execute as @a[tag=mtg.kitted] run function mtgame:burden/clear
function mtgame:clock/hide
execute as @a[tag=mtg.member] run function mtgame:vitals/restore
function mtnpc:market/end_round
function mttide:admin/reset
tellraw @a[tag=mtg.member] {"translate":"minetide.text.3d975ae4d914","fallback":"10 秒后自动还原矿井并返回大厅。","color":"yellow"}
execute if score #practice mtg.match matches 1 run tellraw @a[tag=mtg.member] {"translate":"minetide.text.fcbc60b22f72","fallback":"输入 /trigger mt.exit 可立即退出测试。","color":"yellow"}
