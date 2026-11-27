scoreboard players set @s mt.wait 0
scoreboard players add @s mt.stall 1
data modify storage mttide:work motion set from storage mttide:work runner.lane
function mttide:physics/queue with storage mttide:work body
