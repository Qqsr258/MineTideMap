execute unless score #w3 mt.gate matches 1 run return 0
scoreboard players set #w3 mt.gate 0
scoreboard players remove #open_mask mt.gate 16
function mtgate:shaft/w3/crush
function mtgate:shaft/w3/closed
execute positioned 56.5 79 84.0 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #pair3 mtg.beat = #clock mtg.sys
scoreboard players add #pair3 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/switch
return 1
