execute unless entity @e[type=husk,tag=mt_member,distance=0..] run return run function mttide:squad/end
execute as @a[tag=mt_ready,distance=0..] if score @s mt.pid = #starget mt.ai run tag @s add mt_chased
execute unless entity @a[tag=mt_chased,distance=0..] run return run function mttide:squad/end
execute if score #known mt.range matches 1 if score #held mt.range = #starget mt.ai run return run scoreboard players set #smiss mt.ai 0
execute if score #known mt.range matches 0 if function mttide:squad/in_range run return run scoreboard players set #smiss mt.ai 0
scoreboard players add #smiss mt.ai 1
execute if score #smiss mt.ai matches 100.. run function mttide:squad/end
