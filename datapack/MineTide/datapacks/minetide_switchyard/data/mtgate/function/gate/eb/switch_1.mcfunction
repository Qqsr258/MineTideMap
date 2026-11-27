execute unless dimension minecraft:overworld run return 0
function mtgate:gate/eb/crush_1
function mtgate:gate/eb/apply_1
scoreboard players set #eb mt.gate 1
scoreboard players set #eb mtg.sys 1
scoreboard players add #eb mtg.rev 1
scoreboard players operation #eb mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 68 81 80 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
return 1
