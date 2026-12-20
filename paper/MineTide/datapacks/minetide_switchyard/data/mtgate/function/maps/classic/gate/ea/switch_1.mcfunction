execute unless dimension minecraft:overworld run return 0
function mtgate:gate/ea/crush_1
execute if entity @s[type=minecraft:player] if block 76 78 106 minecraft:waxed_copper_grate run function mtach:journal/position {x:153,y:159,z:215}
execute if entity @s[type=minecraft:player] if block 61 78 86 minecraft:waxed_copper_grate run function mtach:journal/position {x:123,y:160,z:177}
function mtgate:gate/ea/apply_1
scoreboard players set #ea mt.gate 1
scoreboard players set #ea mtg.sys 1
scoreboard players add #ea mtg.rev 1
scoreboard players operation #ea mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 81 81 100 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute positioned 94 83 88 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute if entity @s[type=player] run function mtach:journal/open
return 1
