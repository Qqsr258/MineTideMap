execute unless dimension minecraft:overworld run return 0
function mtgate:gate/na/crush_1
execute if entity @s[type=minecraft:player] if block 20 78 52 minecraft:waxed_copper_grate run function mtach:journal/position {x:43,y:159,z:105}
execute if entity @s[type=minecraft:player] if block 38 78 67 minecraft:waxed_copper_grate run function mtach:journal/position {x:81,y:160,z:135}
function mtgate:gate/na/apply_1
scoreboard players set #na mt.gate 1
scoreboard players set #na mtg.sys 1
scoreboard players add #na mtg.rev 1
scoreboard players operation #na mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 28 81 47 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute positioned 40 83 34 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute if entity @s[type=player] run function mtach:journal/open
return 1
