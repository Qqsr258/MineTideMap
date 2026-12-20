execute unless score #e1 mt.gate matches 1 run return 0
scoreboard players set #e1 mt.gate 0
scoreboard players remove #open_mask mt.gate 2
function mtgate:shaft/e1/crush
function mtgate:shaft/e1/closed
execute positioned 87.0 79 93.5 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #paire14 mtg.beat = #clock mtg.sys
scoreboard players add #paire14 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/switch
return 1
