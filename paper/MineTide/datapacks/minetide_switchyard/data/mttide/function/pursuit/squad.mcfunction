function mttide:field/source
execute if score #src mt.field matches ..-1 run return run scoreboard players set #route mt.ai 0
scoreboard players set #squad_goal mt.ai 1
tag @s add mt_self
scoreboard players operation #march_speed mt.ai = #speed mt.vec
scoreboard players operation #speed mt.vec *= #seven mt.ai
scoreboard players operation #speed mt.vec /= #five mt.ai
scoreboard players operation #id mt.ai = @s mt.id
scoreboard players operation #from mt.ai = @s mt.from
scoreboard players operation #runner mt.ai = @s mt.runner
execute if score #boxed mt.field matches 0 as @e[type=#mttide:runners,tag=mt_member,tag=mt_tide,tag=!mt_self,distance=0..] if score @s mt.id = #id mt.ai if score @s mt.from = #from mt.ai unless score @s mt.wait matches 1.. run tag @s add mt_possible
execute if score #boxed mt.field matches 1 as @e[type=#mttide:runners,tag=mt_member,tag=mt_tide,tag=!mt_self,distance=..2] if score @s mt.id = #id mt.ai if score @s mt.from = #from mt.ai unless score @s mt.wait matches 1.. run tag @s add mt_possible
execute as @e[type=#mttide:runners,tag=mt_possible,distance=0..] unless score @s mt.mode matches 1..3 run tag @s add mt_pick
function mttide:pursuit/try_choices
execute unless entity @s[tag=mt_ranged] if score #route mt.ai matches 0 run function mttide:pursuit/squad_others
scoreboard players operation #speed mt.vec = #march_speed mt.ai
tag @e[tag=mt_pick,distance=0..] remove mt_pick
tag @e[type=#mttide:runners,tag=mt_possible,distance=0..] remove mt_possible
tag @s remove mt_self
