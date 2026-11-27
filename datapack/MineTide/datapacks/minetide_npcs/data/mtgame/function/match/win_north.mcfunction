scoreboard players set #winner mtg.match 1
title @a[tag=mtg.member] title {"translate":"minetide.text.aac2de2c3d0d","fallback":"北翼获胜","color":"aqua"}
tellraw @a[tag=mtg.member] [{"translate":"minetide.text.b7f25d6cf6ee","fallback":"北翼获胜　绿宝石　北翼 "},{"score":{"name":"#north","objective":"mtn.emerald"}},{"translate":"minetide.text.7632695ed1e4","fallback":"　东翼 "},{"score":{"name":"#east","objective":"mtn.emerald"}}]
function mtgame:match/finish
