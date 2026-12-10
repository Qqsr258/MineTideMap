execute unless entity @e[tag=mtguard.se,tag=mtguard.guard,limit=1,sort=nearest] run function mtguard:se/spawn
tag @e[tag=mtguard.se,tag=mtguard.guard,limit=1,sort=nearest] add mtguard.keep
kill @e[tag=mtguard.guard,tag=mtguard.se,tag=!mtguard.keep]
tag @e[tag=mtguard.se,tag=mtguard.guard,limit=1,sort=nearest] remove mtguard.keep
execute as @e[tag=mtguard.se,tag=mtguard.guard,limit=1,sort=nearest] at @s unless entity @s[tag=mtguard.active] unless entity @s[x=73.5,y=78,z=71.5,distance=..0.15] run function mtguard:se/home
