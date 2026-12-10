function mttide:shaft/pick_wave
scoreboard players set #legacy_index mt.wave 0
execute if score #legacy_index mt.wave < #sent mt.wave run function mttide:shaft/dual/legacy_prefix
execute as @e[tag=mt_tide] at @s run function mttide:shaft/dual/legacy_member
