scoreboard players operation #legacy_group mt.wave = #legacy_index mt.wave
scoreboard players operation #legacy_group mt.wave /= #three mt.vec
scoreboard players operation #legacy_group mt.wave += #first mt.wave
scoreboard players operation #legacy_group mt.wave %= #two mt.vec
execute if score #legacy_group mt.wave matches 0 run scoreboard players add #west mt.wave 1
execute if score #legacy_group mt.wave matches 1 run scoreboard players add #east mt.wave 1
scoreboard players add #legacy_index mt.wave 1
execute if score #legacy_index mt.wave < #sent mt.wave run function mttide:shaft/dual/legacy_prefix
