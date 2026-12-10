# Only the currency accepted by the bank is eligible. Preserve mining provenance and all other components.
execute if data storage mtgame:death item.components."minecraft:custom_data" unless data storage mtgame:death item.components."minecraft:custom_data".mtach_miner unless data storage mtgame:death item.components."minecraft:custom_data".mtach_delivery unless data storage mtgame:death item.components."minecraft:custom_data".mtach_cargo run return 0
execute unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
data remove storage mtgame:death item.components."minecraft:custom_data".mtach_cargo
data modify storage mtgame:death item.components."minecraft:custom_data".mtach_delivery set value {pending:1b}
data modify storage mtgame:death item.components."minecraft:custom_data".mtach_delivery.victim set from entity @s UUID
execute store result storage mtgame:death item.components."minecraft:custom_data".mtach_delivery.round int 1 run scoreboard players get @s mtg.round
execute if entity @s[team=mt_north] run data modify storage mtgame:death item.components."minecraft:custom_data".mtach_delivery.team set value "mt_north"
execute if entity @s[team=mt_east] run data modify storage mtgame:death item.components."minecraft:custom_data".mtach_delivery.team set value "mt_east"
# The arena keeps its central chunk loaded throughout both official maps. A stable thrower also works when the victim logs out.
execute unless entity @e[type=marker,tag=mtach.delivery_source,limit=1] run summon marker 64 80 64 {Tags:["mtach.delivery_source"]}
data modify storage mtgame:death thrower set from entity @e[type=marker,tag=mtach.delivery_source,limit=1] UUID
function mtach:delivery/summon with storage mtgame:death
return 1
