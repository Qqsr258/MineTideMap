scoreboard players set #winner mtg.match 2
title @a[tag=mtg.member] title {"translate":"minetide.text.6386459d67cf","fallback":"橙队获胜","color":"gold"}
tellraw @a[tag=mtg.member] [{"translate":"minetide.shaft.variant.text.f05543d5cc1d","fallback":"橙队获胜　绿宝石　青队 "},{"score":{"name":"#north","objective":"mtn.emerald"}},{"translate":"minetide.text.7632695ed1e4","fallback":"　橙队 "},{"score":{"name":"#east","objective":"mtn.emerald"}}]
function mtgame:match/finish
