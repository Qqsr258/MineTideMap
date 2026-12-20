execute if score #w2 mt.gate matches 1 run return 0
execute if score #e2 mt.gate matches 1 run function mtgate:shaft/e2/interlock_close
scoreboard players set #w2 mt.gate 1
scoreboard players add #open_mask mt.gate 4
function mtgate:shaft/w2/open
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:109,y:160,z:204}
execute positioned 54.5 79 102.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #pair2 mtg.beat = #clock mtg.sys
scoreboard players add #pair2 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/open
return 1
