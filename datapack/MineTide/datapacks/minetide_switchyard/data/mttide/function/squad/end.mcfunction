scoreboard players set #starget mt.ai 0
scoreboard players set #smiss mt.ai 0
scoreboard players set #scool mt.ai 0
tag @a[tag=mt_chased] remove mt_chased
scoreboard players set @e[type=husk,tag=mt_member,distance=0..] mt.lost 0
scoreboard players set @e[type=husk,tag=mt_member,scores={mt.mode=1}] mt.mode 2
execute unless entity @e[type=#mttide:runners,tag=mt_member,scores={mt.mode=0}] unless entity @e[type=#mttide:runners,tag=mt_member,scores={mt.mode=4}] run scoreboard players set @e[type=husk,tag=mt_member,scores={mt.mode=2},limit=1] mt.mode 4
