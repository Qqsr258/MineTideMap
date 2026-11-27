tag @s remove mt_new_runner
tag @s add mt_tide
execute unless entity @s[tag=mt_spawn_ready] run function mttide:spawn/configure_existing
execute if entity @s[tag=mt_ranged] run scoreboard players set @s mt.vec 20
tag @s remove mt_spawn_ready
scoreboard players operation @s mt.tier = #tier mt.wave
scoreboard players operation @s mt.id = #round mt.wave
scoreboard players operation @s mt.from = #source mt.wave
function mttide:squad/assign
scoreboard players set @s mt.phase 1
scoreboard players set @s mt.stall 0
scoreboard players set @s mt.hit 8
scoreboard players remove #pending mt.wave 1
scoreboard players add #sent mt.wave 1
execute unless score #batch mt.wave matches 1.. run function mttide:spawn/single_delay
particle minecraft:soul_fire_flame ~ ~0.7 ~ 0.25 0.4 0.25 0.02 10 normal
