execute if score #w1 mt.gate matches 1 run return 0
execute if score #w4 mt.gate matches 1 run function mtgate:shaft/w4/interlock_close
scoreboard players set #w1 mt.gate 1
scoreboard players add #open_mask mt.gate 1
function mtgate:shaft/w1/open
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:82,y:160,z:181}
execute positioned 41.0 79 90.5 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #pairw14 mtg.beat = #clock mtg.sys
scoreboard players add #pairw14 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/open
return 1
