$tag @e[type=#mttide:runners,tag=mt_tide,distance=0..,scores={mt.squad=$(squad)}] add mt_member
scoreboard players operation @e[type=#mttide:runners,tag=mt_member,distance=0..] mt.sframe = #epoch mt.field
$execute if score #players_near_map mt.squad matches 0 if data storage mttide:squads state.g$(squad){target:0,cool:0} run return run function mttide:squad/march_group
$execute if data storage mttide:squads state.g$(squad) run function mttide:squad/read with storage mttide:work nav
$execute unless data storage mttide:squads state.g$(squad) run function mttide:squad/first
scoreboard players set #known mt.range 0
execute if score #native_frame mt.vec matches 1 run function mttide:range/group with storage mttide:work nav
scoreboard players set #scool mt.ai 0
execute if score #starget mt.ai matches 1.. run function mttide:squad/advance
execute unless score #starget mt.ai matches 1.. if score #players_near_map mt.squad matches 1 run function mttide:squad/scout
execute if score #smiss mt.ai matches 1.. run function mttide:squad/scout
execute if score #smiss mt.ai matches 1.. if entity @e[type=husk,tag=mt_member,tag=mt_scout] run function mttide:squad/retarget
execute as @e[type=husk,tag=mt_member,tag=mt_scout,distance=0..] at @s run function mttide:mob/tick
execute as @e[type=#mttide:runners,tag=mt_member,tag=!mt_scout,distance=0..] at @s run function mttide:mob/tick
$execute store result storage mttide:squads state.g$(squad).target int 1 run scoreboard players get #starget mt.ai
$execute store result storage mttide:squads state.g$(squad).miss int 1 run scoreboard players get #smiss mt.ai
$execute store result storage mttide:squads state.g$(squad).cool int 1 run scoreboard players get #scool mt.ai
scoreboard players operation @e[type=husk,tag=mt_member,distance=0..] mt.target = #starget mt.ai
scoreboard players operation @e[type=husk,tag=mt_member,distance=0..] mt.miss = #smiss mt.ai
scoreboard players operation @e[type=husk,tag=mt_member,distance=0..] mt.cool = #scool mt.ai
tag @e[type=husk,tag=mt_scout,distance=0..] remove mt_scout
tag @a[tag=mt_chased] remove mt_chased
tag @e[type=#mttide:runners,tag=mt_member,distance=0..] remove mt_member
