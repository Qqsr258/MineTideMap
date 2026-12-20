execute if score #e4 mt.gate matches 1 run return 0
execute if score #e1 mt.gate matches 1 run function mtgate:shaft/e1/interlock_close
scoreboard players set #e4 mt.gate 1
scoreboard players add #open_mask mt.gate 128
function mtgate:shaft/e4/open
execute if entity @s[type=minecraft:player] run function mtach:journal/position {x:167,y:160,z:144}
execute positioned 83.5 79 72.0 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..16] ~ ~ ~ 0.7 0.75
scoreboard players operation #paire14 mtg.beat = #clock mtg.sys
scoreboard players add #paire14 mtg.rev 1
scoreboard players add #gate_epoch mt.gate 1
execute if entity @s[type=player] run function mtach:journal/open
return 1
