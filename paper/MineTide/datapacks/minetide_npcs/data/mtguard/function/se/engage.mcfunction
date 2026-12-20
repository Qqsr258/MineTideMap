tag @a[tag=mtg.kitted,tag=mtg.play,tag=!mtg.down,gamemode=!spectator,scores={mtguard.se=1..},sort=nearest,limit=1,distance=..95] add mtguard.target
tag @a[tag=mtguard.target] add mtj.se
tag @s add mtguard.active
execute if score @s mtguard.cool matches 1.. run scoreboard players remove @s mtguard.cool 1
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=20}] positioned 73.5 78 71.5 unless entity @s[distance=..20] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=21}] positioned 73.5 78 71.5 unless entity @s[distance=..21] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=28}] positioned 73.5 78 71.5 unless entity @s[distance=..28] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=31}] positioned 73.5 78 71.5 unless entity @s[distance=..31] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=35}] positioned 73.5 78 71.5 unless entity @s[distance=..35] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=38}] positioned 73.5 78 71.5 unless entity @s[distance=..38] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=44}] positioned 73.5 78 71.5 unless entity @s[distance=..44] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=45}] positioned 73.5 78 71.5 unless entity @s[distance=..45] run return run function mtguard:se/home
execute if entity @a[tag=mtguard.target,scores={mtguard.lse=47}] positioned 73.5 78 71.5 unless entity @s[distance=..47] run return run function mtguard:se/home
execute unless score @s mtguard.pace matches 1.. if entity @a[tag=mtguard.target,distance=1.81..] run function mtguard:se/route
execute if score @s mtguard.pace matches 1.. at @s run function mtguard:walk
execute at @s if entity @a[tag=mtguard.target,distance=..2.3] unless score @s mtguard.cool matches 1.. anchored eyes facing entity @a[tag=mtguard.target,limit=1] eyes positioned ^ ^ ^0.50 if block ~ ~ ~ #mtguard:vision positioned ^ ^ ^0.45 if block ~ ~ ~ #mtguard:vision run function mtguard:slash
tag @a[tag=mtguard.target] remove mtguard.target
