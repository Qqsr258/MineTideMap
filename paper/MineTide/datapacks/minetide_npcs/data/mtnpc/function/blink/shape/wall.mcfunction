execute if block ~ ~ ~ #minecraft:walls[up=true] positioned ~0.25 ~ ~0.25 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.5 ~-0.5 ~-1.5 if entity @s[dx=1,dy=1,dz=1] run return 1
execute unless block ~ ~ ~ #minecraft:walls[north=none] positioned ~0.3125 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.625 ~-0.5 ~-1.5 if entity @s[dx=1,dy=1,dz=1] run return 1
execute unless block ~ ~ ~ #minecraft:walls[east=none] positioned ~0.5 ~ ~0.3125 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.5 ~-0.5 ~-1.625 if entity @s[dx=1,dy=1,dz=1] run return 1
execute unless block ~ ~ ~ #minecraft:walls[south=none] positioned ~0.3125 ~ ~0.5 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.625 ~-0.5 ~-1.5 if entity @s[dx=1,dy=1,dz=1] run return 1
execute unless block ~ ~ ~ #minecraft:walls[west=none] positioned ~ ~ ~0.3125 if entity @s[dx=1,dy=1,dz=1] positioned ~-1.5 ~-0.5 ~-1.625 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
