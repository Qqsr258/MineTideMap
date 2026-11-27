scoreboard players operation #half mt.wave = #total mt.wave
scoreboard players operation #half mt.wave /= #two mt.vec
execute if score #trios mt.wave matches 1 run scoreboard players operation #half mt.wave /= #three mt.vec
execute if score #trios mt.wave matches 1 run scoreboard players operation #half mt.wave *= #three mt.vec
