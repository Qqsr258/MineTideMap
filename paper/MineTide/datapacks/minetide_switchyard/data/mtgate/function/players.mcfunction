execute unless dimension minecraft:overworld run return 0
execute if score #phase mtg.match matches 1 run return run function mtgate:match/players
scoreboard players remove @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,scores={mtg.issue=1..}] mtg.issue 1
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator,tag=!mtgate.visited] at @s run function mtgate:tool/welcome
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator,scores={mt.tool=1..}] at @s run function mtgate:tool/request
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator,scores={mt.status=1..}] at @s run function mtgate:status/show
scoreboard players enable @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator] mt.tool
scoreboard players enable @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator] mt.status
