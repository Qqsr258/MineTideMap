execute if block ~ ~ ~ #minecraft:fence_gates[open=false,facing=north] positioned ~ ~ ~0.375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-0.5 ~-1.75 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:fence_gates[open=false,facing=east] positioned ~0.375 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.75 ~-0.5 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:fence_gates[open=false,facing=south] positioned ~ ~ ~0.375 if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-0.5 ~-1.75 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:fence_gates[open=false,facing=west] positioned ~0.375 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.75 ~-0.5 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
