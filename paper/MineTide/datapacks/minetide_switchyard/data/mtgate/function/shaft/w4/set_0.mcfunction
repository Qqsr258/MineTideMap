execute unless score #w4 mt.gate matches 1 run return 0
scoreboard players set #w4 mt.gate 0
scoreboard players remove #open_mask mt.gate 64
function mtgate:shaft/w4/crush
function mtgate:shaft/w4/closed
execute positioned 44.5 79 72.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #pairw14 mtg.beat = #clock mtg.sys
scoreboard players add #pairw14 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/switch
return 1
