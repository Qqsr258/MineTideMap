scoreboard players set #source mt.wave 1
scoreboard players operation #vindex mt.wave = #east mt.wave
scoreboard players operation #vindex mt.wave /= #three mt.vec
scoreboard players operation #vindex mt.wave *= #two mt.vec
execute unless score #first mt.wave matches 1 run scoreboard players add #vindex mt.wave 1
scoreboard players operation #vsquad mt.wave = #vindex mt.wave
scoreboard players add #vsquad mt.wave 1
scoreboard players operation #vindex mt.wave *= #three mt.vec
scoreboard players operation #slot mt.wave = #east mt.wave
scoreboard players operation #slot mt.wave %= #three mt.vec
scoreboard players operation #vindex mt.wave += #slot mt.wave
function mttide:spawn/emit_merged_e
