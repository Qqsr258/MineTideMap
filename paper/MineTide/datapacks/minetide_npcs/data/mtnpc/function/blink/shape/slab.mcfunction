execute if block ~ ~ ~ #minecraft:slabs[type=bottom] positioned ~ ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1.5 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:slabs[type=top] positioned ~ ~0.5 ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1.5 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:slabs[type=double] positioned ~ ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
