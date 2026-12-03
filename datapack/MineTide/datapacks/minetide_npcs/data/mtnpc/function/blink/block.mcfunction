execute if block ~ ~ ~ #minecraft:slabs run return run function mtnpc:blink/shape/slab
execute if block ~ ~ ~ #minecraft:stairs run return run function mtnpc:blink/shape/stair
execute if block ~ ~ ~ #minecraft:trapdoors run return run function mtnpc:blink/shape/trapdoor
execute if block ~ ~ ~ #minecraft:fences run return run function mtnpc:blink/shape/fence
execute if block ~ ~ ~ #minecraft:walls run return run function mtnpc:blink/shape/wall
execute if block ~ ~ ~ minecraft:iron_bars run return run function mtnpc:blink/shape/bars
execute if block ~ ~ ~ #minecraft:fence_gates run return run function mtnpc:blink/shape/gate
execute if block ~ ~ ~ minecraft:chain run return run function mtnpc:blink/shape/chain
execute if block ~ ~ ~ minecraft:lantern run return run function mtnpc:blink/shape/lantern
execute if block ~ ~ ~ #minecraft:wool_carpets run return run function mtnpc:blink/shape/carpet
execute if block ~ ~ ~ minecraft:chest run return run function mtnpc:blink/shape/chest
execute if block ~ ~ ~ #minecraft:anvil run return run function mtnpc:blink/shape/anvil
execute if block ~ ~ ~ #minecraft:cauldrons run return run function mtnpc:blink/shape/cauldron
execute if block ~ ~ ~ minecraft:scaffolding run return run function mtnpc:blink/shape/scaffold
execute if entity @s[dx=0,dy=0,dz=0] run return 1
return 0
