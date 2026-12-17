execute if entity @s[tag=mtg.editor] run return 0
execute if entity @s[tag=mttut.watching] run return 0
execute if entity @s[gamemode=creative] run return 0
execute if entity @s[gamemode=spectator] run return 0
execute unless dimension minecraft:overworld run return run execute in minecraft:overworld run tp @s 40.5 140 24.5 180 0
execute unless entity @s[x=29,y=139,z=13,dx=22,dy=10,dz=22] run tp @s 40.5 140 24.5 180 0
