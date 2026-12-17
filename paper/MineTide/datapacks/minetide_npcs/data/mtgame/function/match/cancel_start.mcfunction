scoreboard players set #phase mtg.match 0
title @a[tag=mtg.member] reset
function mtgame:arena/clear_arrows
effect clear @a[tag=mtg.member,tag=mtg.play]
execute as @a[tag=mtg.preparing] run function mtgame:vitals/ready
execute as @a[tag=mtg.member] run function mtgame:vitals/restore
scoreboard players set #practice mtg.match 0
execute if score #build mt.maps matches 1..3 run return run function mtengine:cancel
function mtgame:arena/release
