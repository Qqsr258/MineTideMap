execute if entity @s[tag=mt_no_path,tag=!mt_scout] if score @s mt.wait matches 1..98 if score #knock mt.ai matches 0 if score @s mt.retry_mask = #mask mt.field unless score @s mt.retry_slot = #scan_slot mt.squad if data storage mttide:work runner{OnGround:1b} run return run function mttide:pursuit/rest
execute if entity @s[tag=mt_no_path] run tag @s remove mt_no_path
execute if predicate mttide:in_team_base run return run function mttide:pursuit/wait
execute if entity @s[tag=mt_ranged] run return run function mttide:pursuit/travel
execute if score #starget mt.ai matches 1.. run return run function mttide:pursuit/follow_player
execute if entity @s[tag=mt_scout] run return run function mttide:pursuit/nearby
function mttide:pursuit/travel
