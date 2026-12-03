execute if block ~ ~ ~ minecraft:lantern[hanging=true] positioned ~0.3125 ~0.0625 ~0.3125 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.625 ~-1.5625 ~-1.625 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:lantern[hanging=true] positioned ~0.375 ~0.5 ~0.375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.75 ~-1.875 ~-1.75 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:lantern[hanging=false] positioned ~0.3125 ~ ~0.3125 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.625 ~-1.5625 ~-1.625 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:lantern[hanging=false] positioned ~0.375 ~0.4375 ~0.375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.75 ~-1.875 ~-1.75 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
