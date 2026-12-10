tag @s add mtguard.current
scoreboard players operation #shot mtguard.id = @s mtguard.id
tag @s remove mtguard.hit
execute if entity @s[tag=mtguard.shot.ne] run tag @e[tag=mtguard.guard,tag=mtguard.ne,limit=1] add mtguard.shooter
execute if entity @s[tag=mtguard.shot.sw] run tag @e[tag=mtguard.guard,tag=mtguard.sw,limit=1] add mtguard.shooter
execute at @s unless entity @s[tag=mtguard.hit] run function mtguard:bow/advance
execute at @s unless entity @s[tag=mtguard.hit] run function mtguard:bow/advance
execute at @s unless entity @s[tag=mtguard.hit] run function mtguard:bow/advance
execute at @s unless entity @s[tag=mtguard.hit] run function mtguard:bow/advance
tag @e[tag=mtguard.shooter] remove mtguard.shooter
tag @s remove mtguard.current
execute if entity @s[tag=mtguard.hit] run kill @s
