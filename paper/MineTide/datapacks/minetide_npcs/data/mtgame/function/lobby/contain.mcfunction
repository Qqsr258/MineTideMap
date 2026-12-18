execute if entity @s[tag=mttut.watching] run return 0
execute if score #pvp mtg.match matches 1 if score #phase mtg.match matches 0..1 if dimension minecraft:overworld if entity @s[gamemode=adventure,tag=!mtg.kitted,x=39,y=139,z=35,dx=2,dy=5,dz=6] run return 1
execute if score #pvp mtg.match matches 1 if score #phase mtg.match matches 0..1 if dimension minecraft:overworld if entity @s[gamemode=adventure,tag=!mtg.kitted,x=28,y=139,z=42,dx=24,dy=9,dz=24] run return 1
execute unless dimension minecraft:overworld run return run execute in minecraft:overworld run tp @s 40.5 140 24.5 180 0
execute unless entity @s[x=29,y=139,z=13,dx=22,dy=10,dz=22] run tp @s 40.5 140 24.5 180 0
