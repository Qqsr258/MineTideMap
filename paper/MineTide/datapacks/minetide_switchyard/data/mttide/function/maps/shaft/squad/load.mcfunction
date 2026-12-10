scoreboard objectives add mt.squad dummy
scoreboard objectives add mt.sframe dummy
function mttide:range/load
scoreboard players set #three mt.squad 3
scoreboard players set #scan_period mt.squad 4
function mttide:squad/clear_routes
execute unless score #distance_clock mt.squad matches 1 run function mttide:squad/migrate_clock
function mtchase:load
