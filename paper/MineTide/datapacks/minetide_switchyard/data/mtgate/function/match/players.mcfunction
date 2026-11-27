execute unless dimension minecraft:overworld run return 0
execute as @a[x=0,y=64,z=0,dx=127,dy=47,dz=127,gamemode=!spectator,tag=mtg.play] if score @s mtg.round = #round mtg.match if score @s mt.status matches 1.. run function mtgate:status/show
execute as @a[x=0,y=64,z=0,dx=127,dy=47,dz=127,gamemode=!spectator,tag=mtg.play] if score @s mtg.round = #round mtg.match run scoreboard players enable @s mt.status
