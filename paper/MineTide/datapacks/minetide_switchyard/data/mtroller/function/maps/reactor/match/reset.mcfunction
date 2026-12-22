scoreboard objectives add mt.reactor dummy
scoreboard objectives add mtg.heat dummy
scoreboard players reset * mtg.heat
scoreboard players set #cycle mt.reactor 0
scoreboard players set #valve_cd mt.reactor 0
scoreboard players set #preview mt.reactor 0
scoreboard players set #ten mt.reactor 10
function mtgame:maps/reactor/hazard/surge_end
execute in mtarena:reactor if loaded 46 73 59 run setblock 46 73 59 minecraft:waxed_copper_bulb[lit=true,powered=false]
execute in mtarena:reactor if loaded 81 73 68 run setblock 81 73 68 minecraft:waxed_copper_bulb[lit=true,powered=false]
