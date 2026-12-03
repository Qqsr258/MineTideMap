execute positioned ~0.4375 ~ ~0.4375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.875 ~-1 ~-1.875 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:iron_bars[north=true] positioned ~0.4375 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.875 ~-1 ~-1.5 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:iron_bars[east=true] positioned ~0.5 ~ ~0.4375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.5 ~-1 ~-1.875 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:iron_bars[south=true] positioned ~0.4375 ~ ~0.5 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.875 ~-1 ~-1.5 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ minecraft:iron_bars[west=true] positioned ~ ~ ~0.4375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.5 ~-1 ~-1.875 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
