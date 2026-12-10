data modify storage mtnpc:vault batch.owner set from entity @s UUID
execute store result storage mtnpc:vault batch.round int 1 run scoreboard players get @s mtg.round
execute if entity @s[team=mt_north] run data modify storage mtnpc:vault batch.team set value "mt_north"
execute if entity @s[team=mt_east] run data modify storage mtnpc:vault batch.team set value "mt_east"
function mtach:mining/take with storage mtnpc:vault batch
