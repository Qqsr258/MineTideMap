scoreboard players set #winner mtg.match 1
title @a[tag=mtg.member] title {"translate":"minetide.shaft.variant.text.aac2de2c3d0d","fallback":"青队获胜","color":"aqua"}
tellraw @a[tag=mtg.member] [{"translate":"minetide.shaft.variant.text.b7f25d6cf6ee","fallback":"青队获胜　绿宝石　青队 "},{"score":{"name":"#north","objective":"mtn.emerald"}},{"translate":"minetide.text.7632695ed1e4","fallback":"　橙队 "},{"score":{"name":"#east","objective":"mtn.emerald"}}]
function mtgame:match/finish
