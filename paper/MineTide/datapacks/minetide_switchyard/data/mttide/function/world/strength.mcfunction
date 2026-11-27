scoreboard players set #tier mt.wave 0
scoreboard players set #wave_step mt.wave 0
execute unless score #elapsed mtg.match matches 1.. run return 0
scoreboard players operation #tier mt.wave = #elapsed mtg.match
scoreboard players operation #tier mt.wave /= #minute mt.vec
scoreboard players set #interval mt.vec 3
execute if score #growth mtg.match matches 1.. run scoreboard players operation #interval mt.vec = #growth mtg.match
scoreboard players operation #tier mt.wave /= #interval mt.vec
scoreboard players operation #wave_step mt.wave = #tier mt.wave
execute if score #wave_step mt.wave matches 7.. run scoreboard players set #wave_step mt.wave 6
execute if score #tier mt.wave matches 6.. run scoreboard players set #tier mt.wave 5
