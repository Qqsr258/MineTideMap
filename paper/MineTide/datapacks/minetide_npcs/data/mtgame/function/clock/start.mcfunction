scoreboard players operation #clock_max mtg.match = #deadline mtg.match
scoreboard players operation #clock_max mtg.match /= #ticks_per_sec mtg.match
bossbar set mtgame:clock max 1
bossbar set mtgame:clock value 1
execute if score #deadline mtg.match matches 1.. store result bossbar mtgame:clock max run scoreboard players get #clock_max mtg.match
function mtgame:clock/update
bossbar set mtgame:clock visible true
