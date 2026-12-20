execute unless dimension minecraft:overworld run return 0
function mtgate:gate/ea/crush_0
execute if entity @s[type=minecraft:player] if block 80 78 100 minecraft:waxed_copper_grate run function mtach:journal/position {x:163,y:159,z:201}
execute if entity @s[type=minecraft:player] if block 94 78 85 minecraft:waxed_copper_grate run function mtach:journal/position {x:189,y:161,z:177}
function mtgate:gate/ea/apply_0
scoreboard players set #ea mt.gate 0
scoreboard players set #ea mtg.sys 1
scoreboard players add #ea mtg.rev 1
scoreboard players operation #ea mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 76 81 107 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute positioned 61 82 88 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute if entity @s[type=player] run function mtach:journal/open
return 1
