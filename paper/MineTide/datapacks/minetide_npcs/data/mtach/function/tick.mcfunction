execute as @a unless score @s mtach.seen = @s mtach.leave run function mtach:player/join
execute unless score #phase mtg.match matches 1 run return 0
execute unless score #practice mtg.match matches 0 run return 0
function mtach:explore/vanilla/tick
execute as @a[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,tag=!mtg.watch,gamemode=!spectator] at @s if function mtach:player/ensure_round run function mtach:explore/tick
function mtach:damage/tick
