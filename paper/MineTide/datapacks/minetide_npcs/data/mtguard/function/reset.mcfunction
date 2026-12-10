kill @e[tag=mtguard.shot]
tag @a remove mtguard.target
tag @a remove mtguard.intercept
scoreboard players reset * mtguard.nw
scoreboard players reset * mtguard.ne
scoreboard players reset * mtguard.sw
scoreboard players reset * mtguard.se
execute as @e[tag=mtguard.guard,tag=mtguard.nw] run function mtguard:nw/home
execute as @e[tag=mtguard.guard,tag=mtguard.ne] run function mtguard:ne/home
execute as @e[tag=mtguard.guard,tag=mtguard.sw] run function mtguard:sw/home
execute as @e[tag=mtguard.guard,tag=mtguard.se] run function mtguard:se/home
