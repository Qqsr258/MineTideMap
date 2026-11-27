execute unless score @s mt.runner matches 1.. run function mttide:pursuit/init
execute if score @s mt.hit matches 1.. run scoreboard players remove @s mt.hit 1
scoreboard players set #route mt.ai 0
scoreboard players set #contact mt.ai 0
scoreboard players set #exit_tried mt.ai 0
scoreboard players set #native_body mt.vec 0
execute if score #native_frame mt.vec matches 1 run function mttide:physics/read
execute unless score #native_body mt.vec matches 1 run data modify storage mttide:work runner set from entity @s
execute store result score #hurt mt.ai run data get storage mttide:work runner.HurtTime
execute if score #hurt mt.ai matches 4.. if data storage mttide:work runner{OnGround:0b} run tag @s add mt_air_hit
execute if entity @s[tag=mt_air_hit] if data storage mttide:work runner{OnGround:1b} run tag @s remove mt_air_hit
scoreboard players set #knock mt.ai 0
execute if score #hurt mt.ai matches 4.. run scoreboard players set #knock mt.ai 1
execute if entity @s[tag=mt_air_hit] run scoreboard players set #knock mt.ai 1
execute unless score @s mt.mode matches 2 if score @s mt.leader matches 1.. run function mttide:pursuit/clear_lead
function mttide:field/begin
function mttide:pursuit/dispatch
scoreboard players set #keep_impulse mt.ai 0
execute if entity @s[tag=mt_air_hit] run scoreboard players set #keep_impulse mt.ai 1
execute if score @s mt.wait matches 0 run scoreboard players set #keep_impulse mt.ai 1
execute if score #knock mt.ai matches 1 if score #keep_impulse mt.ai matches 1 if entity @s[tag=mt_tide] run function mttide:pursuit/restore_impulse
execute if score #squad_goal mt.ai matches 1 run tag @e[type=#mttide:runners,tag=mt_member,tag=mt_goal] remove mt_goal
execute if score #starget mt.ai matches 1.. run tag @a[tag=mt_goal] remove mt_goal
