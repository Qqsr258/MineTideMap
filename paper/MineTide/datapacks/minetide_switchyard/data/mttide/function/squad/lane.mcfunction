$execute if data storage mttide:squads lanes.g$(squad).p$(origin).m$(mask).n$(node) run return run function mttide:nav/previous with storage mttide:squads lanes.g$(squad).p$(origin).m$(mask).n$(node)
$function mttide:nav/at/$(node)
$execute if entity @s[tag=mt_tide] store result storage mttide:squads lanes.g$(squad).p$(origin).m$(mask).n$(node).node int 1 run scoreboard players get @s mt.i
