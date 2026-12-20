execute if score #fb1 mt.gate matches 1 run return 0
scoreboard players set #fb1 mt.gate 1
function mtgate:fungus/b1/paint1
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:123,y:159,z:93}
execute positioned 61 78 46 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..18] ~ ~ ~ 0.8 0.75
