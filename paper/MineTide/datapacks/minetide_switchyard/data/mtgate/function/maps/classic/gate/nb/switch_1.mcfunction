execute unless dimension minecraft:overworld run return 0
function mtgate:gate/nb/crush_1
execute if entity @s[type=minecraft:player] if block 43 78 55 minecraft:waxed_copper_grate run function mtach:journal/position {x:89,y:159,z:111}
function mtgate:gate/nb/apply_1
scoreboard players set #nb mt.gate 1
scoreboard players set #nb mtg.sys 1
scoreboard players add #nb mtg.rev 1
scoreboard players operation #nb mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 48 81 60 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute if entity @s[type=player] run function mtach:journal/open
return 1
