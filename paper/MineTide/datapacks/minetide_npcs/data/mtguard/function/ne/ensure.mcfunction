execute unless entity @e[tag=mtguard.ne,tag=mtguard.guard,limit=1,sort=nearest] run function mtguard:ne/spawn
tag @e[tag=mtguard.ne,tag=mtguard.guard,limit=1,sort=nearest] add mtguard.keep
kill @e[tag=mtguard.guard,tag=mtguard.ne,tag=!mtguard.keep]
tag @e[tag=mtguard.ne,tag=mtguard.guard,limit=1,sort=nearest] remove mtguard.keep
execute as @e[tag=mtguard.ne,tag=mtguard.guard,limit=1,sort=nearest] at @s unless entity @s[tag=mtguard.active] unless entity @s[x=75.5,y=78,z=56.5,distance=..0.15] run function mtguard:ne/home
