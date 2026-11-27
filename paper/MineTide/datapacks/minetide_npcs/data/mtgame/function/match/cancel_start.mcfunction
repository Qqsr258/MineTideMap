scoreboard players set #phase mtg.match 0
title @a[tag=mtg.member] reset
execute as @a[tag=mtg.preparing] run function mtgame:vitals/ready
execute as @a[tag=mtg.member] run function mtgame:vitals/restore
scoreboard players set #practice mtg.match 0
function mtgame:arena/release
