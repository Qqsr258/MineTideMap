execute if block ~ ~ ~ #minecraft:trapdoors[open=false,half=bottom] positioned ~ ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1.8125 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:trapdoors[open=false,half=top] positioned ~ ~0.8125 ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1.8125 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:trapdoors[open=true,facing=north] positioned ~ ~ ~0.8125 if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1 ~-1.8125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:trapdoors[open=true,facing=south] positioned ~ ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1 ~-1 ~-1.8125 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:trapdoors[open=true,facing=east] positioned ~ ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.8125 ~-1 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
execute if block ~ ~ ~ #minecraft:trapdoors[open=true,facing=west] positioned ~0.8125 ~ ~ if entity @s[dx=1,dy=1,dz=1] positioned ~-1.8125 ~-1 ~-1 if entity @s[dx=1,dy=1,dz=1] run return 1
return 0
