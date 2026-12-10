# One loot stage per half of the configured monster growth interval, measured at defeat.
scoreboard players set #drop_period mt.vec 3
execute if score #growth mtg.match matches 1.. run scoreboard players operation #drop_period mt.vec = #growth mtg.match
scoreboard players set #half_minute mt.vec 600
scoreboard players set #drop_stage mt.vec 0
execute if score #elapsed mtg.match matches 1.. run scoreboard players operation #drop_stage mt.vec = #elapsed mtg.match
scoreboard players operation #drop_stage mt.vec /= #half_minute mt.vec
scoreboard players operation #drop_stage mt.vec /= #drop_period mt.vec
execute if score #drop_stage mt.vec matches 1 run return run function mttide:loot/buckets_1
execute if score #drop_stage mt.vec matches 2 run return run function mttide:loot/buckets_2
execute if score #drop_stage mt.vec matches 3 run return run function mttide:loot/buckets_3
execute if score #drop_stage mt.vec matches 4 run return run function mttide:loot/buckets_4
execute if score #drop_stage mt.vec matches 5.. run return run function mttide:loot/buckets_5
return run function mttide:loot/buckets_0
