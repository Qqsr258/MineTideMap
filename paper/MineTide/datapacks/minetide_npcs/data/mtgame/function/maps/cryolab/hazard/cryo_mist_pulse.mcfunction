execute in minecraft:overworld run particle minecraft:snowflake 64.0 70.0 64.0 10 1.4 8 0.04 130 force
execute in minecraft:overworld run particle minecraft:cloud 64.0 69.5 64.0 9 0.8 7 0.02 55 force
execute in minecraft:overworld positioned 64.0 70 64.0 run playsound minecraft:block.powder_snow.step ambient @a[distance=..50] ~ ~ ~ 1.0 0.7
execute in minecraft:overworld as @a[tag=mtg.play,gamemode=!spectator,x=53,y=68,z=55,dx=21,dy=3,dz=17] run effect give @s minecraft:slowness 2 1 true
execute in minecraft:overworld as @a[tag=mtg.play,gamemode=!spectator,x=53,y=68,z=55,dx=21,dy=3,dz=17] run effect give @s minecraft:mining_fatigue 2 0 true
execute in minecraft:overworld run title @a[tag=mtg.play,gamemode=!spectator,x=53,y=68,z=55,dx=21,dy=3,dz=17] actionbar {"text":"❄ 钻探井寒雾弥漫！速登外环台地或弯折蓝冰滑轨！","color":"aqua","bold":true}
