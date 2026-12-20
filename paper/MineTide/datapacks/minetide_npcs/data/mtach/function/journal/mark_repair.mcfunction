$execute unless data storage mtgame:gear_risk risk{new:"$(old)"} run data modify storage mtgame:gear_risk risk.item.components."minecraft:custom_data".mt_repair.material set value "$(old)"
$execute if data storage mtgame:gear_risk risk{new:"$(old)"} run data modify storage mtgame:gear_risk risk.item.components."minecraft:custom_data".mt_repair.levels set from storage mtgame:gear_risk risk.levels
