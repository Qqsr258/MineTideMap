scoreboard objectives add mt.reactor dummy
scoreboard players set #cycle mt.reactor 0
scoreboard players set #valve_cd mt.reactor 0
scoreboard players set #preview mt.reactor 0
scoreboard players set #ten mt.reactor 10
function mtgame:maps/reactor/hazard/surge_end
execute in minecraft:overworld if loaded 46 73 59 run setblock 46 73 59 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute in minecraft:overworld if loaded 81 73 68 run setblock 81 73 68 minecraft:waxed_copper_bulb[lit=true,powered=false]
