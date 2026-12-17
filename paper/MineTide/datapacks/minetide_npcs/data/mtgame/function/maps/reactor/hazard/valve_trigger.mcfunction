execute unless score #phase mtg.match matches 1 run return 0
execute if score #valve_cd mt.reactor matches 1.. run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.7 0.5
execute if score #cycle mt.reactor matches 224.. run return run playsound minecraft:block.note_block.bass player @s ~ ~ ~ 0.7 0.5
scoreboard players set #cycle mt.reactor 224
scoreboard players set #valve_cd mt.reactor 380
execute in minecraft:overworld positioned 63.5 73 63.5 run playsound minecraft:block.iron_trapdoor.open block @a[distance=..65] ~ ~ ~ 1.0 0.6
function mtgame:maps/reactor/hazard/warn_bottom
execute in minecraft:overworld if loaded 46 73 59 run setblock 46 73 59 minecraft:waxed_copper_bulb[lit=false,powered=false]
execute in minecraft:overworld if loaded 81 73 68 run setblock 81 73 68 minecraft:waxed_copper_bulb[lit=false,powered=false]
return 1
