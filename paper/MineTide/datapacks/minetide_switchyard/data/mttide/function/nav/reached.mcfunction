scoreboard players operation @s mt.node = @s mt.i
scoreboard players set @s mt.stall 0
execute store result storage mttide:work nav.node int 1 run scoreboard players get @s mt.node
function mttide:nav/choose with storage mttide:work nav
execute if entity @s[tag=mt_tide] run function mttide:move/vector
