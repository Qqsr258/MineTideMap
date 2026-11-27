scoreboard players set #take mtn.sys 2147483647
scoreboard players operation #take mtn.sys -= #north mtn.emerald
scoreboard players operation #take mtn.sys < #carried mtn.sys
execute store result storage mtnpc:vault batch.count int 1 run scoreboard players get #take mtn.sys
function mtnpc:bank/take_emerald with storage mtnpc:vault batch
scoreboard players operation #north mtn.emerald += #moved mtn.sys
scoreboard players operation #deposited mtn.sys += #moved mtn.sys
