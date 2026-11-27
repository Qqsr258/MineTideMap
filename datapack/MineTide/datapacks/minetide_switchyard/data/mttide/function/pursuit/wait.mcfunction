scoreboard players add @s mt.wait 1
function mttide:field/stop_horizontal
execute unless data storage mttide:field_work pending run function mttide:pursuit/defer_probe
function mttide:field/retry
execute if score @s mt.wait matches 100.. run function mttide:mob/stranded
