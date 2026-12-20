tag @a[tag=mtg.kitted,tag=mtg.play,tag=!mtg.down,gamemode=!spectator,scores={mtguard.nw=1..},sort=nearest,limit=1,distance=..95] add mtguard.target
tag @a[tag=mtguard.target] add mtj.nw
tag @s add mtguard.active
execute if score @s mtguard.cool matches 1.. run scoreboard players remove @s mtguard.cool 1
execute if entity @a[tag=mtguard.target,scores={mtguard.lnw=20}] positioned 50.5 79 60.5 unless entity @s[distance=..20] run return run function mtguard:nw/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lnw=21}] positioned 50.5 79 60.5 unless entity @s[distance=..21] run return run function mtguard:nw/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lnw=23}] positioned 50.5 79 60.5 unless entity @s[distance=..23] run return run function mtguard:nw/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lnw=25}] positioned 50.5 79 60.5 unless entity @s[distance=..25] run return run function mtguard:nw/home
execute unless score @s mtguard.pace matches 1.. if entity @a[tag=mtguard.target,distance=1.81..] run function mtguard:nw/route
execute if score @s mtguard.pace matches 1.. at @s run function mtguard:walk
execute at @s if entity @a[tag=mtguard.target,distance=..2.3] unless score @s mtguard.cool matches 1.. anchored eyes facing entity @a[tag=mtguard.target,limit=1] eyes positioned ^ ^ ^0.50 if block ~ ~ ~ #mtguard:vision positioned ^ ^ ^0.45 if block ~ ~ ~ #mtguard:vision run function mtguard:slash
tag @a[tag=mtguard.target] remove mtguard.target
