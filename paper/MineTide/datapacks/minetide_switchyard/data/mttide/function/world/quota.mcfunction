scoreboard players set #trios mt.wave 1
scoreboard players set #groups mt.wave 4
execute if score #phase mtg.match matches 1 run scoreboard players operation #groups mt.wave += #wave_step mt.wave
scoreboard players operation #total mt.wave = #groups mt.wave
scoreboard players operation #total mt.wave *= #three mt.vec
