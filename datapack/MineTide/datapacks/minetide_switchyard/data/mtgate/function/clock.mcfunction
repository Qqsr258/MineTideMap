execute unless dimension minecraft:overworld run return 0
execute as @a[scores={mtg.work=1..}] at @s run function mtgate:work/tick
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
scoreboard players remove @a[x=0,y=64,z=0,dx=127,dy=47,dz=127,scores={mtg.cool=1..}] mtg.cool 1
scoreboard players add #clock mtg.sys 1
scoreboard players add #pulse mtg.sys 1
execute if score #pulse mtg.sys matches 20.. run function mtgate:service
execute if score #pn mtg.cool matches 1.. run scoreboard players remove #pn mtg.cool 1
execute if score #pe mtg.cool matches 1.. run scoreboard players remove #pe mtg.cool 1
