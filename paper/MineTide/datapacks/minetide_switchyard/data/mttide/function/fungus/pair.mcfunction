scoreboard players set #delay mt.wave 8
scoreboard players operation #line mt.wave = #slot mt.wave
scoreboard players operation #line mt.wave /= #three mt.vec
scoreboard players operation #line mt.wave %= #two mt.vec
scoreboard players operation #third mt.wave = #slot mt.wave
scoreboard players operation #third mt.wave %= #three mt.vec
scoreboard players operation #group mt.wave = #slot mt.wave
scoreboard players operation #group mt.wave /= #three mt.vec
scoreboard players set #bow mt.wave 0
execute if score #third mt.wave matches 2 if score #group mt.wave < #wave_step mt.wave run scoreboard players set #bow mt.wave 1
execute if score #fnorth mt.wave matches 1 positioned 35.5 77 60.5 run function mttide:fungus/spawn0
execute if score #fnorth mt.wave matches 0 positioned 125.5 77 60.5 run function mttide:fungus/spawn1
execute if score #line mt.wave matches 0 positioned 80.5 77 127.5 run function mttide:fungus/spawn2
execute if score #line mt.wave matches 1 positioned 80.5 77 127.5 run function mttide:fungus/spawn3
scoreboard players add #slot mt.wave 1
