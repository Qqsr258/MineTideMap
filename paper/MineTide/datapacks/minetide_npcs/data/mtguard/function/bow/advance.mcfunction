tp @s ^ ^ ^0.47
scoreboard players remove @s mtguard.life 1
execute at @s unless block ~ ~ ~ #mtguard:vision run tag @s add mtguard.hit
execute if score @s mtguard.life matches ..0 run tag @s add mtguard.hit
execute if entity @s[tag=mtguard.hit] run return 0
execute at @s positioned ~-0.5 ~-0.5 ~-0.5 as @a[gamemode=!spectator,dx=0,dy=0,dz=0] unless score @s mtguard.id = #shot mtguard.id run tag @e[tag=mtguard.current,limit=1] add mtguard.hit
execute if entity @s[tag=mtguard.hit] run return 0
execute at @s positioned ~-0.5 ~-0.5 ~-0.5 as @a[tag=mtg.kitted,tag=mtg.play,tag=!mtg.down,gamemode=!spectator,dx=0,dy=0,dz=0] if score @s mtguard.id = #shot mtguard.id run function mtguard:bow/hit
