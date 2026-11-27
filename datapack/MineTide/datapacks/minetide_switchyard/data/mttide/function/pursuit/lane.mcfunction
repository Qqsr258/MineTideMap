execute if score #native_body mt.vec matches 1 if data storage mttide:work runner.lane if score @s mt.guard matches ..-1 unless score @s mt.stall matches 25.. run return run function mttide:physics/lane
execute if entity @s[tag=mt_navigating] if score @s mt.guard matches 0.. run function mttide:nav/guard
execute store result storage mttide:work lane.x double 0.001 run scoreboard players get @s mt.x
execute store result storage mttide:work lane.y double 0.001 run scoreboard players get @s mt.y
execute store result storage mttide:work lane.z double 0.001 run scoreboard players get @s mt.z
execute store result score #lane mt.ai run function mttide:pursuit/lane_ok with storage mttide:work lane
execute if score #lane mt.ai matches 1 unless score @s mt.stall matches 25.. run return run function mttide:pursuit/march
scoreboard players set @s mt.mode 4
function mttide:lock/release
function mttide:pursuit/exit_first
