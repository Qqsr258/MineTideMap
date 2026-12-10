tag @a[tag=mt.hunt5] remove mt.hunt5
tag @s add mt.hunt5
scoreboard players set #found mt.chase 1
scoreboard players operation @e[type=husk,tag=mt_tide,scores={mt.squad=5}] mt.target = @s mt.pid
scoreboard players set @e[type=husk,tag=mt_tide,scores={mt.squad=5}] mt.mode 1
execute as @e[type=husk,tag=mt.walk,scores={mt.squad=5}] run function mttide:shaft/dual/pause
tag @e[type=husk,tag=mt_tide,scores={mt.squad=5}] add mt.dual_chasing
tag @e[type=husk,tag=mt.dual_chasing,tag=mt.waypoint,scores={mt.squad=5}] remove mt.waypoint
