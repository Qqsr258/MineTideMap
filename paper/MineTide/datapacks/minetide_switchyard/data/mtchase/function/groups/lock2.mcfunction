tag @a[tag=mt.hunt2] remove mt.hunt2
tag @s add mt.hunt2
scoreboard players set #found mt.chase 1
scoreboard players operation @e[type=husk,tag=mt_tide,scores={mt.squad=2}] mt.target = @s mt.pid
scoreboard players set @e[type=husk,tag=mt_tide,scores={mt.squad=2}] mt.mode 1
execute as @e[type=husk,tag=mt.walk,scores={mt.squad=2}] run function mttide:shaft/dual/pause
tag @e[type=husk,tag=mt_tide,scores={mt.squad=2}] add mt.dual_chasing
tag @e[type=husk,tag=mt.dual_chasing,tag=mt.waypoint,scores={mt.squad=2}] remove mt.waypoint
