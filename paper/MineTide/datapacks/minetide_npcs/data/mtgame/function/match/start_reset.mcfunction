scoreboard players set #op mtg.match 2
scoreboard players set #result mtg.match 200
function mtgame:arena/prepare
function mtgame:match/clear_round
function mtgame:clock/hide
gamemode spectator @a[tag=mtg.kitted,gamemode=!spectator]
tellraw @a[tag=mtg.member] {"translate":"minetide.text.88fc9017624e","fallback":"正在还原矿井，完成后可重新分队。","color":"yellow"}
