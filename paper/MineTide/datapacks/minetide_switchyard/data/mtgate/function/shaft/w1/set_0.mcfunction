execute unless score #w1 mt.gate matches 1 run return 0
scoreboard players set #w1 mt.gate 0
scoreboard players remove #open_mask mt.gate 1
function mtgate:shaft/w1/crush
function mtgate:shaft/w1/closed
execute positioned 41.0 79 90.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #pairw14 mtg.beat = #clock mtg.sys
scoreboard players add #pairw14 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/switch
return 1
