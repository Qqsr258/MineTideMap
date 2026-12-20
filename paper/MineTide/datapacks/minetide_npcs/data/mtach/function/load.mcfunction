scoreboard objectives add mtach.round dummy
scoreboard objectives add mtach.hauled dummy
scoreboard objectives add mtach.kills dummy
scoreboard objectives add mtach.deaths dummy
scoreboard objectives add mtach.seen dummy
scoreboard objectives add mtach.leave minecraft.custom:minecraft.leave_game
scoreboard players reset * mtach.seen
execute store result storage mtach:match round int 1 run scoreboard players get #round mtg.match
function mtach:explore/load
scoreboard objectives add mtach.dmg dummy
scoreboard objectives add mtach.dshown dummy
scoreboard objectives add mtach.prog dummy
scoreboard objectives add mtach.smith dummy
scoreboard objectives add mtach.order dummy
scoreboard players set #1000 mtach.prog 1000
function mtach:damage/load
scoreboard objectives add mtach.swept dummy
scoreboard objectives add mtach.haul_total dummy
scoreboard objectives add mt.best_away dummy
scoreboard objectives add mt.best_death dummy
scoreboard objectives add mt.best_kill dummy
scoreboard objectives add mt.best_ore dummy
