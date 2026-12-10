scoreboard players set #winner mtg.match 0
title @a[tag=mtg.member] title {"translate":"minetide.text.7abfac4154a5","fallback":"本局平局","color":"yellow"}
tellraw @a[tag=mtg.member] [{"translate":"minetide.shaft.variant.text.61e85cc81e7e","fallback":"本局平局　绿宝石　青队 "},{"score":{"name":"#north","objective":"mtn.emerald"}},{"translate":"minetide.text.7632695ed1e4","fallback":"　橙队 "},{"score":{"name":"#east","objective":"mtn.emerald"}}]
function mtgame:match/finish
