execute if score #phase mtg.match matches 0 run return run function mtgame:maps/reactor/hazard/preview_ambient
execute unless score #phase mtg.match matches 1 run return 0
execute if score #valve_cd mt.reactor matches 1.. run scoreboard players remove #valve_cd mt.reactor 1
execute if score #valve_cd mt.reactor matches 0 run function mtgame:maps/reactor/hazard/valve_lamp_on
scoreboard players add #cycle mt.reactor 1
execute if score #cycle mt.reactor matches 340.. run function mtgame:maps/reactor/hazard/surge_end
execute if score #cycle mt.reactor matches 340.. run scoreboard players set #cycle mt.reactor 0
execute if score #cycle mt.reactor matches 28 run function mtgame:maps/reactor/hazard/gauge_6
execute if score #cycle mt.reactor matches 56 run function mtgame:maps/reactor/hazard/gauge_5
execute if score #cycle mt.reactor matches 84 run function mtgame:maps/reactor/hazard/gauge_4
execute if score #cycle mt.reactor matches 112 run function mtgame:maps/reactor/hazard/gauge_3
execute if score #cycle mt.reactor matches 140 run function mtgame:maps/reactor/hazard/gauge_2
execute if score #cycle mt.reactor matches 168 run function mtgame:maps/reactor/hazard/gauge_1
execute if score #cycle mt.reactor matches 196 run function mtgame:maps/reactor/hazard/gauge_0
execute if score #cycle mt.reactor matches 0..249 run function mtgame:maps/reactor/hazard/updraft_tick
scoreboard players operation #mod10 mt.reactor = #cycle mt.reactor
scoreboard players operation #mod10 mt.reactor %= #ten mt.reactor
execute if score #cycle mt.reactor matches 0..249 if score #mod10 mt.reactor matches 0 run function mtgame:maps/reactor/hazard/updraft_visual
execute if score #cycle mt.reactor matches 224 run function mtgame:maps/reactor/hazard/warn_bottom
execute if score #cycle mt.reactor matches 236 run function mtgame:maps/reactor/hazard/warn_bottom
execute if score #cycle mt.reactor matches 250 run function mtgame:maps/reactor/hazard/surge_start
execute if score #cycle mt.reactor matches 250..339 if score #mod10 mt.reactor matches 0 run function mtgame:maps/reactor/hazard/surge_pulse
execute if score #mod10 mt.reactor matches 0 run execute in mtarena:reactor positioned 63.5 69.0 63.5 as @a[tag=mtg.play,gamemode=!spectator,distance=..22.8] at @s if block ~ ~-0.35 ~ minecraft:magma_block run function mtgame:maps/reactor/hazard/melt_hit
