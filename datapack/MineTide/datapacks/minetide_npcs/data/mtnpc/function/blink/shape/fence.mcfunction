execute positioned ~0.375 ~ ~0.375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.75 ~-0.5 ~-1.75 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:fences[north=true] positioned ~0.375 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.75 ~-0.5 ~-1.5 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:fences[east=true] positioned ~0.5 ~ ~0.375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.5 ~-0.5 ~-1.75 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:fences[south=true] positioned ~0.375 ~ ~0.5 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.75 ~-0.5 ~-1.5 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:fences[west=true] positioned ~ ~ ~0.375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.5 ~-0.5 ~-1.75 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
