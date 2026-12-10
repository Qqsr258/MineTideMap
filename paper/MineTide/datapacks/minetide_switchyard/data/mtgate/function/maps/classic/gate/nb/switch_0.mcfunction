execute unless dimension minecraft:overworld run return 0
function mtgate:gate/nb/crush_0
function mtgate:gate/nb/apply_0
scoreboard players set #nb mt.gate 0
scoreboard players set #nb mtg.sys 1
scoreboard players add #nb mtg.rev 1
scoreboard players operation #nb mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 44 81 55 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
return 1
