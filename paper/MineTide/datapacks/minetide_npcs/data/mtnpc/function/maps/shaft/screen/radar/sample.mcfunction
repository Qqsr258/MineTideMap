execute store result score #pos mtn.sys run data get entity @s Pos[0] 100
scoreboard players operation #dx mtn.sys = #pos mtn.sys
execute if score @s mtn.radarX = @s mtn.radarX run scoreboard players operation #dx mtn.sys -= @s mtn.radarX
execute unless score @s mtn.radarX = @s mtn.radarX store result score #dx mtn.sys run data get entity @s Motion[0] 500
scoreboard players operation @s mtn.radarX = #pos mtn.sys
scoreboard players operation #x mtn.sys = #pos mtn.sys
scoreboard players remove #x mtn.sys 1650
scoreboard players operation #tie mtn.sys = #x mtn.sys
scoreboard players operation #tie mtn.sys %= #pair_pitch mtn.sys
scoreboard players add #x mtn.sys 200
execute if score #tie mtn.sys matches 200 run scoreboard players remove #x mtn.sys 1
scoreboard players operation #x mtn.sys /= #cell_pitch mtn.sys
execute if score #x mtn.sys matches ..-1 run scoreboard players set #x mtn.sys 0
execute if score #x mtn.sys matches 24.. run scoreboard players set #x mtn.sys 23
execute store result storage mtnpc:radar cell.x int 1 run scoreboard players get #x mtn.sys
execute store result score #pos mtn.sys run data get entity @s Pos[2] 100
scoreboard players operation #dz mtn.sys = #pos mtn.sys
execute if score @s mtn.radarZ = @s mtn.radarZ run scoreboard players operation #dz mtn.sys -= @s mtn.radarZ
execute unless score @s mtn.radarZ = @s mtn.radarZ store result score #dz mtn.sys run data get entity @s Motion[2] 500
scoreboard players operation @s mtn.radarZ = #pos mtn.sys
scoreboard players operation #z mtn.sys = #pos mtn.sys
scoreboard players remove #z mtn.sys 4050
scoreboard players operation #tie mtn.sys = #z mtn.sys
scoreboard players operation #tie mtn.sys %= #pair_pitch mtn.sys
scoreboard players add #z mtn.sys 200
execute if score #tie mtn.sys matches 200 run scoreboard players remove #z mtn.sys 1
scoreboard players operation #z mtn.sys /= #cell_pitch mtn.sys
execute if score #z mtn.sys matches ..-1 run scoreboard players set #z mtn.sys 0
execute if score #z mtn.sys matches 21.. run scoreboard players set #z mtn.sys 20
execute store result storage mtnpc:radar cell.z int 1 run scoreboard players get #z mtn.sys
scoreboard players operation #cell mtn.sys = #z mtn.sys
scoreboard players operation #cell mtn.sys *= #width mtn.sys
scoreboard players operation #cell mtn.sys += #x mtn.sys
execute store result storage mtnpc:radar cell.id int 1 run scoreboard players get #cell mtn.sys
execute if score #dx mtn.sys matches 0 if score #dz mtn.sys matches 0 if entity @s[tag=mt_tide,tag=!mt.dual_return,tag=!mt.dual_chasing,tag=!mt.dual_air,scores={mt.dleft=1..}] run function mtnpc:screen/radar/heading
function mtnpc:screen/radar/add with storage mtnpc:radar cell
