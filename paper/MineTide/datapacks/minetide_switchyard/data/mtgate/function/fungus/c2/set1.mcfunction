execute if score #fc2 mt.gate matches 1 run return 0
scoreboard players set #fc2 mt.gate 1
function mtgate:fungus/c2/paint1
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:241,y:159,z:227}
execute positioned 120 78 113 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..18] ~ ~ ~ 0.8 0.75
