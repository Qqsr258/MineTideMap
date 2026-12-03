execute if block ~ ~ ~ minecraft:chest[type=single] positioned ~0.0625 ~ ~0.0625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.125 ~-1.125 ~-1.125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=left,facing=north] positioned ~0.0625 ~ ~0.0625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.0625 ~-1.125 ~-1.125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=right,facing=north] positioned ~ ~ ~0.0625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.0625 ~-1.125 ~-1.125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=left,facing=east] positioned ~0.0625 ~ ~0.0625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.125 ~-1.125 ~-1.0625 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=right,facing=east] positioned ~0.0625 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.125 ~-1.125 ~-1.0625 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=left,facing=south] positioned ~ ~ ~0.0625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.0625 ~-1.125 ~-1.125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=right,facing=south] positioned ~0.0625 ~ ~0.0625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.0625 ~-1.125 ~-1.125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=left,facing=west] positioned ~0.0625 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.125 ~-1.125 ~-1.0625 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chest[type=right,facing=west] positioned ~0.0625 ~ ~0.0625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.125 ~-1.125 ~-1.0625 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
