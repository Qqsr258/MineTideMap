tag @a[tag=mt.hunt9] remove mt.hunt9
tag @s add mt.hunt9
scoreboard players set #found mt.chase 1
scoreboard players operation @e[type=husk,tag=mt_tide,scores={mt.squad=9}] mt.target = @s mt.pid
scoreboard players set @e[type=husk,tag=mt_tide,scores={mt.squad=9}] mt.mode 1
execute as @e[type=husk,tag=mt.walk,scores={mt.squad=9}] run function mttide:shaft/dual/pause
tag @e[type=husk,tag=mt_tide,scores={mt.squad=9}] add mt.dual_chasing
tag @e[type=husk,tag=mt.dual_chasing,tag=mt.waypoint,scores={mt.squad=9}] remove mt.waypoint
