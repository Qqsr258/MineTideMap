execute unless score #active mt.maps matches 2 run return 0
execute if score #build mt.maps matches 1..2 run return 0
tag @a[tag=mtguard.target] remove mtguard.target
execute as @a[scores={mtguard.nw=1..}] at @s unless dimension minecraft:overworld run scoreboard players reset @s mtguard.nw
execute as @a[scores={mtguard.nw=1..}] unless entity @s[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator] run scoreboard players reset @s mtguard.nw
execute in minecraft:overworld positioned 50.5 79 60.5 as @a[distance=20.001..,scores={mtguard.nw=1..,mtguard.lnw=20}] run scoreboard players reset @s mtguard.nw
execute in minecraft:overworld positioned 50.5 79 60.5 as @a[distance=21.001..,scores={mtguard.nw=1..,mtguard.lnw=21}] run scoreboard players reset @s mtguard.nw
execute in minecraft:overworld positioned 50.5 79 60.5 as @a[distance=23.001..,scores={mtguard.nw=1..,mtguard.lnw=23}] run scoreboard players reset @s mtguard.nw
execute in minecraft:overworld positioned 50.5 79 60.5 as @a[distance=25.001..,scores={mtguard.nw=1..,mtguard.lnw=25}] run scoreboard players reset @s mtguard.nw
execute in minecraft:overworld positioned 50.5 79 60.5 if entity @a[distance=..25,scores={mtguard.nw=1..}] as @e[tag=mtguard.nw,tag=mtguard.guard,limit=1,sort=nearest] at @s run function mtguard:nw/engage
execute in minecraft:overworld positioned 50.5 79 60.5 unless entity @a[distance=..25,scores={mtguard.nw=1..}] as @e[tag=mtguard.guard,tag=mtguard.nw,tag=mtguard.active] run function mtguard:nw/home
scoreboard players remove @a[scores={mtguard.nw=1..}] mtguard.nw 1
execute as @a[scores={mtguard.ne=1..}] at @s unless dimension minecraft:overworld run scoreboard players reset @s mtguard.ne
execute as @a[scores={mtguard.ne=1..}] unless entity @s[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator] run scoreboard players reset @s mtguard.ne
execute in minecraft:overworld positioned 75.5 78 56.5 as @a[distance=21.001..,scores={mtguard.ne=1..,mtguard.lne=20}] run scoreboard players reset @s mtguard.ne
execute in minecraft:overworld positioned 75.5 78 56.5 as @a[distance=21.001..,scores={mtguard.ne=1..,mtguard.lne=21}] run scoreboard players reset @s mtguard.ne
execute in minecraft:overworld positioned 75.5 78 56.5 as @a[distance=22.001..,scores={mtguard.ne=1..,mtguard.lne=22}] run scoreboard players reset @s mtguard.ne
execute in minecraft:overworld positioned 75.5 78 56.5 as @a[distance=23.001..,scores={mtguard.ne=1..,mtguard.lne=23}] run scoreboard players reset @s mtguard.ne
execute in minecraft:overworld positioned 75.5 78 56.5 if entity @a[distance=..23,scores={mtguard.ne=1..}] as @e[tag=mtguard.ne,tag=mtguard.guard,limit=1,sort=nearest] at @s run function mtguard:ne/engage
execute in minecraft:overworld positioned 75.5 78 56.5 unless entity @a[distance=..23,scores={mtguard.ne=1..}] as @e[tag=mtguard.guard,tag=mtguard.ne,tag=mtguard.active] run function mtguard:ne/home
scoreboard players remove @a[scores={mtguard.ne=1..}] mtguard.ne 1
execute as @a[scores={mtguard.sw=1..}] at @s unless dimension minecraft:overworld run scoreboard players reset @s mtguard.sw
execute as @a[scores={mtguard.sw=1..}] unless entity @s[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=20.001..,scores={mtguard.sw=1..,mtguard.lsw=20}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=21.001..,scores={mtguard.sw=1..,mtguard.lsw=21}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=28.001..,scores={mtguard.sw=1..,mtguard.lsw=28}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=32.001..,scores={mtguard.sw=1..,mtguard.lsw=32}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=37.001..,scores={mtguard.sw=1..,mtguard.lsw=37}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=38.001..,scores={mtguard.sw=1..,mtguard.lsw=38}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=41.001..,scores={mtguard.sw=1..,mtguard.lsw=41}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=42.001..,scores={mtguard.sw=1..,mtguard.lsw=42}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 as @a[distance=43.001..,scores={mtguard.sw=1..,mtguard.lsw=43}] run scoreboard players reset @s mtguard.sw
execute in minecraft:overworld positioned 56.5 78 71.5 if entity @a[distance=..43,scores={mtguard.sw=1..}] as @e[tag=mtguard.sw,tag=mtguard.guard,limit=1,sort=nearest] at @s run function mtguard:sw/engage
execute in minecraft:overworld positioned 56.5 78 71.5 unless entity @a[distance=..43,scores={mtguard.sw=1..}] as @e[tag=mtguard.guard,tag=mtguard.sw,tag=mtguard.active] run function mtguard:sw/home
scoreboard players remove @a[scores={mtguard.sw=1..}] mtguard.sw 1
execute as @a[scores={mtguard.se=1..}] at @s unless dimension minecraft:overworld run scoreboard players reset @s mtguard.se
execute as @a[scores={mtguard.se=1..}] unless entity @s[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,gamemode=!spectator] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=20.001..,scores={mtguard.se=1..,mtguard.lse=20}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=21.001..,scores={mtguard.se=1..,mtguard.lse=21}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=28.001..,scores={mtguard.se=1..,mtguard.lse=28}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=31.001..,scores={mtguard.se=1..,mtguard.lse=31}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=35.001..,scores={mtguard.se=1..,mtguard.lse=35}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=38.001..,scores={mtguard.se=1..,mtguard.lse=38}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=44.001..,scores={mtguard.se=1..,mtguard.lse=44}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=45.001..,scores={mtguard.se=1..,mtguard.lse=45}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 as @a[distance=47.001..,scores={mtguard.se=1..,mtguard.lse=47}] run scoreboard players reset @s mtguard.se
execute in minecraft:overworld positioned 73.5 78 71.5 if entity @a[distance=..47,scores={mtguard.se=1..}] as @e[tag=mtguard.se,tag=mtguard.guard,limit=1,sort=nearest] at @s run function mtguard:se/engage
execute in minecraft:overworld positioned 73.5 78 71.5 unless entity @a[distance=..47,scores={mtguard.se=1..}] as @e[tag=mtguard.guard,tag=mtguard.se,tag=mtguard.active] run function mtguard:se/home
scoreboard players remove @a[scores={mtguard.se=1..}] mtguard.se 1
execute as @e[type=minecraft:item_display,tag=mtguard.shot] at @s run function mtguard:bow/flight
