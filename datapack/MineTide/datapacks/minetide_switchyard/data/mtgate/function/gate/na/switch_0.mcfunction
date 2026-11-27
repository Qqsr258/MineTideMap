execute unless dimension minecraft:overworld run return 0
function mtgate:gate/na/crush_0
function mtgate:gate/na/apply_0
scoreboard players set #na mt.gate 0
scoreboard players set #na mtg.sys 1
scoreboard players add #na mtg.rev 1
scoreboard players operation #na mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 21 81 52 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute positioned 40 82 67 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
return 1
