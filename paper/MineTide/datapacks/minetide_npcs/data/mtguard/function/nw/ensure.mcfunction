execute unless entity @e[tag=mtguard.nw,tag=mtguard.guard,limit=1,sort=nearest] run function mtguard:nw/spawn
tag @e[tag=mtguard.nw,tag=mtguard.guard,limit=1,sort=nearest] add mtguard.keep
kill @e[tag=mtguard.guard,tag=mtguard.nw,tag=!mtguard.keep]
tag @e[tag=mtguard.nw,tag=mtguard.guard,limit=1,sort=nearest] remove mtguard.keep
execute as @e[tag=mtguard.nw,tag=mtguard.guard,limit=1,sort=nearest] at @s unless entity @s[tag=mtguard.active] unless entity @s[x=50.5,y=79,z=60.5,distance=..0.15] run function mtguard:nw/home
