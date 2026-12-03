execute if block ~ ~ ~ minecraft:chain[axis=x] positioned ~ ~0.40625 ~0.40625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1.8125 ~-1.8125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chain[axis=y] positioned ~0.40625 ~ ~0.40625 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.8125 ~-1 ~-1.8125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:chain[axis=z] positioned ~0.40625 ~0.40625 ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.8125 ~-1.8125 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
