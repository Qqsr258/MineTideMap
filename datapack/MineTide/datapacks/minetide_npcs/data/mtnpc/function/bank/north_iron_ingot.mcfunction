scoreboard players set #take mtn.sys 2147483647
scoreboard players operation #take mtn.sys -= #north mtn.iron
scoreboard players operation #take mtn.sys < #carried mtn.sys
execute store result storage mtnpc:vault batch.count int 1 run scoreboard players get #take mtn.sys
function mtnpc:bank/take_iron_ingot with storage mtnpc:vault batch
scoreboard players operation #north mtn.iron += #moved mtn.sys
scoreboard players operation #deposited mtn.sys += #moved mtn.sys
