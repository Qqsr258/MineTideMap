scoreboard players set #family mt.wave 0
execute if score #w4 mt.gate matches 1 if score #e4 mt.gate matches 1 if score #w1 mt.gate matches 1 if score #w2 mt.gate matches 1 if score #e3 mt.gate matches 1 run scoreboard players set #family mt.wave 2
execute if score #w4 mt.gate matches 1 if score #e4 mt.gate matches 1 if score #e1 mt.gate matches 1 if score #e2 mt.gate matches 1 if score #w3 mt.gate matches 1 run scoreboard players set #family mt.wave 4
scoreboard players set #west mt.wave 0
scoreboard players set #east mt.wave 0
scoreboard players operation #first mt.wave = #round mt.wave
scoreboard players operation #first mt.wave %= #two mt.vec
scoreboard players operation #west_max mt.wave = #half mt.wave
scoreboard players operation #east_max mt.wave = #total mt.wave
scoreboard players operation #east_max mt.wave -= #half mt.wave
execute if score #first mt.wave matches 0 run scoreboard players operation #west_max mt.wave >< #east_max mt.wave
execute store result score #walkers mt.dseg if entity @e[tag=mt_tide,tag=mt.walk]
execute store result score #returns mt.dseg if entity @e[tag=mt_tide,tag=mt.dual_return]
