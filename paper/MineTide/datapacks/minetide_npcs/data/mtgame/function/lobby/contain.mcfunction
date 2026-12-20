execute if entity @s[tag=mttut.watching] run return 0
execute if entity @s[tag=mtedit.editor] run return 0
execute unless dimension minecraft:overworld run return run execute in minecraft:overworld run tp @s 50.5 140 35.5 180 0
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1 if entity @s[tag=mtg.play,tag=!mtg.watch,team=mt_north,x=33,y=129,z=2,dx=6,dy=10,dz=5] run return 0
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1 if entity @s[tag=mtg.play,tag=!mtg.watch,team=mt_east,x=61,y=129,z=2,dx=6,dy=10,dz=5] run return 0
execute unless entity @s[x=0,y=139,z=0,dx=100,dy=26,dz=96] run tp @s 50.5 140 35.5 180 0
