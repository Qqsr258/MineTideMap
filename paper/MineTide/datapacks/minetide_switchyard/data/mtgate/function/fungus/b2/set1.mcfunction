execute if score #fb2 mt.gate matches 1 run return 0
scoreboard players set #fb2 mt.gate 1
function mtgate:fungus/b2/paint1
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:199,y:159,z:93}
execute positioned 99 78 46 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..18] ~ ~ ~ 0.8 0.75
