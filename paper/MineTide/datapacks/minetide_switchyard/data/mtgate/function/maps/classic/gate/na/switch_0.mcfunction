execute unless dimension minecraft:overworld run return 0
function mtgate:gate/na/crush_0
execute if entity @s[type=minecraft:player] if block 28 78 46 minecraft:waxed_copper_grate run function mtach:journal/position {x:57,y:159,z:95}
execute if entity @s[type=minecraft:player] if block 37 78 34 minecraft:waxed_copper_grate run function mtach:journal/position {x:81,y:161,z:69}
function mtgate:gate/na/apply_0
scoreboard players set #na mt.gate 0
scoreboard players set #na mtg.sys 1
scoreboard players add #na mtg.rev 1
scoreboard players operation #na mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 21 81 52 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute positioned 40 82 67 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute if entity @s[type=player] run function mtach:journal/open
return 1
