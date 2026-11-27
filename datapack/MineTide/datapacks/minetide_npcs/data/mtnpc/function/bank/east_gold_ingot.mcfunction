scoreboard players set #take mtn.sys 2147483647
scoreboard players operation #take mtn.sys -= #east mtn.gold
scoreboard players operation #take mtn.sys < #carried mtn.sys
execute store result storage mtnpc:vault batch.count int 1 run scoreboard players get #take mtn.sys
function mtnpc:bank/take_gold_ingot with storage mtnpc:vault batch
scoreboard players operation #east mtn.gold += #moved mtn.sys
scoreboard players operation #deposited mtn.sys += #moved mtn.sys
