execute unless score #built mttut.s matches 1 if loaded 192 140 16 if loaded 336 140 32 in minecraft:overworld run function mttut:stage/build
execute unless score #active mttut.s matches 1 run return 0
scoreboard players enable @a[tag=mttut.watching] mt.exit
scoreboard players add @a[tag=mttut.watching] mttut.s 1
execute as @a[tag=mttut.watching] at @s if predicate mttut:is_sneaking run scoreboard players add @s mttut.sneak 1
execute as @a[tag=mttut.watching] at @s unless predicate mttut:is_sneaking run scoreboard players set @s mttut.sneak 0
execute as @a[tag=mttut.watching,scores={mttut.sneak=4..}] run function mttut:player/stop
execute unless entity @a[tag=mttut.watching] run return run execute in minecraft:overworld run function mttut:director/shutdown
execute in minecraft:overworld unless entity bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 run summon minecraft:item_display 196.6 143.02 22.0 {UUID:[I;-1111106980,-2017437648,-1194584701,-1438795303],Tags:["mttut.cam"],Invulnerable:1b,teleport_duration:2}
gamemode spectator @a[tag=mttut.watching,gamemode=!spectator]
execute in minecraft:overworld run function mttut:director/step
execute as @a[tag=mttut.watching,scores={mttut.s=1..3}] run function mttut:player/relatch
execute as @a[tag=mttut.watching,scores={mttut.s=6}] run function mttut:player/relatch
execute as @a[tag=mttut.watching,scores={mttut.s=12}] run function mttut:player/relatch
execute as @a[tag=mttut.watching,scores={mttut.s=24}] run function mttut:player/relatch
execute as @a[tag=mttut.watching] at @s unless entity @e[tag=mttut.cam,distance=..0.8] run function mttut:player/relatch
execute as @a[tag=mttut.watching] run spectate bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 @s
