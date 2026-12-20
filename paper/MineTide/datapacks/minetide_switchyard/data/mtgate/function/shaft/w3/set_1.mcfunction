execute if score #w3 mt.gate matches 1 run return 0
execute if score #e3 mt.gate matches 1 run function mtgate:shaft/e3/interlock_close
scoreboard players set #w3 mt.gate 1
scoreboard players add #open_mask mt.gate 16
function mtgate:shaft/w3/open
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:113,y:160,z:168}
execute positioned 56.5 79 84.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #pair3 mtg.beat = #clock mtg.sys
scoreboard players add #pair3 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/open
return 1
