scoreboard players set #period mt.wave 1800
execute if score #wavegap mtg.match matches 1..300 run scoreboard players operation #period mt.wave = #wavegap mtg.match
execute if score #wavegap mtg.match matches 1..300 run scoreboard players operation #period mt.wave *= #second mt.vec
scoreboard players operation #wait mt.wave = #period mt.wave
