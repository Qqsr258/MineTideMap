execute unless dimension minecraft:overworld run return 0
function mtgate:gate/na/crush_1
function mtgate:gate/na/apply_1
scoreboard players set #na mt.gate 1
scoreboard players set #na mtg.sys 1
scoreboard players add #na mtg.rev 1
scoreboard players operation #na mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 28 81 47 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute positioned 40 83 34 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
return 1
