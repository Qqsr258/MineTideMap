execute positioned ~ ~0.875 ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1.875 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:scaffolding[bottom=true] positioned ~ ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1.875 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute positioned ~ ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.875 ~-1 ~-1.875 if entity @s[dx=1,dy=1,dz=1] run return 1
execute positioned ~ ~ ~0.875 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.875 ~-1 ~-1.875 if entity @s[dx=1,dy=1,dz=1] run return 1
execute positioned ~0.875 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.875 ~-1 ~-1.875 if entity @s[dx=1,dy=1,dz=1] run return 1
execute positioned ~0.875 ~ ~0.875 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.875 ~-1 ~-1.875 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
