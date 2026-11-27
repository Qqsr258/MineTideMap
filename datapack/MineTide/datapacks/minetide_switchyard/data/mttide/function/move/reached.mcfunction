scoreboard players set @s mt.stall 0
execute if score @s mt.i = @s mt.clear run function mttide:lock/release
scoreboard players operation @s mt.i += @s mt.dir
function mttide:move/advance
execute if entity @s[tag=mt_tide] run function mttide:move/vector
