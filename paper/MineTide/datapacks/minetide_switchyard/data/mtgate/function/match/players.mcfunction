execute unless dimension minecraft:overworld run return 0
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator,tag=mtg.play] if score @s mtg.round = #round mtg.match if score @s mt.status matches 1.. run function mtgate:status/show
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator,tag=mtg.play] if score @s mtg.round = #round mtg.match run scoreboard players enable @s mt.status
