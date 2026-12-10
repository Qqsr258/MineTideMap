tag @a[tag=mt.hunt1] remove mt.hunt1
tag @s add mt.hunt1
scoreboard players set #found mt.chase 1
scoreboard players operation @e[type=husk,tag=mt_tide,scores={mt.squad=1}] mt.target = @s mt.pid
scoreboard players set @e[type=husk,tag=mt_tide,scores={mt.squad=1}] mt.mode 1
execute as @e[type=husk,tag=mt.walk,scores={mt.squad=1}] run function mttide:shaft/dual/pause
tag @e[type=husk,tag=mt_tide,scores={mt.squad=1}] add mt.dual_chasing
tag @e[type=husk,tag=mt.dual_chasing,tag=mt.waypoint,scores={mt.squad=1}] remove mt.waypoint
