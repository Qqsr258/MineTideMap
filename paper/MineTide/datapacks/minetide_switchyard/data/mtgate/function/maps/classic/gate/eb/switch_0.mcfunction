execute unless dimension minecraft:overworld run return 0
function mtgate:gate/eb/crush_0
execute if entity @s[type=minecraft:player] if block 67 78 80 minecraft:waxed_copper_grate run function mtach:journal/position {x:137,y:159,z:161}
function mtgate:gate/eb/apply_0
scoreboard players set #eb mt.gate 0
scoreboard players set #eb mtg.sys 1
scoreboard players add #eb mtg.rev 1
scoreboard players operation #eb mtg.beat = #clock mtg.sys
playsound minecraft:block.lever.click block @s ~ ~ ~ 0.75 1
execute positioned 73 81 84 run playsound minecraft:block.iron_trapdoor.close block @a[distance=..16] ~ ~ ~ 0.65 0.85
execute if entity @s[type=player] run function mtach:journal/open
return 1
