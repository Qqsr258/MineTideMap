function mttide:spawn/setup
function mttide:nav/start_n
scoreboard players add #cadence mt.wave 1
scoreboard players set #delay mt.wave 9
execute if score #cadence mt.wave matches 3 run scoreboard players set #delay mt.wave 8
execute if score #cadence mt.wave matches 3 run scoreboard players set #cadence mt.wave 0
execute if score #sent mt.wave = #half mt.wave run scoreboard players set #delay mt.wave 127
