scoreboard players set #take mtn.sys 2147483647
scoreboard players operation #take mtn.sys -= #north mtn.emerald
scoreboard players operation #take mtn.sys < #carried mtn.sys
execute store result storage mtnpc:vault batch.count int 1 run scoreboard players get #take mtn.sys
function mtnpc:bank/take_emerald with storage mtnpc:vault batch
execute if score #moved mtn.sys matches 1.. if score #north mtn.emerald < #goal mtg.match if score #deadline mtg.match matches 1.. if function mtach:player/ensure_round run function mtach:bank/wire_window
scoreboard players operation #north mtn.emerald += #moved mtn.sys
scoreboard players operation #deposited mtn.sys += #moved mtn.sys
execute unless score #north mtn.emerald >= #goal mtg.match run scoreboard players set #wire mtn.sys 0
