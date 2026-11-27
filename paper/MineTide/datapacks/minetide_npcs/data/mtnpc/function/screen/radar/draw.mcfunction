$scoreboard players operation #dx mtn.sys = #c$(id) mtn.radarX
$scoreboard players operation #dz mtn.sys = #c$(id) mtn.radarZ
scoreboard players set #arrow mtn.sys 8
scoreboard players operation #ax mtn.sys = #dx mtn.sys
execute if score #ax mtn.sys matches ..-1 run scoreboard players operation #ax mtn.sys *= #negative mtn.sys
scoreboard players operation #twice_x mtn.sys = #ax mtn.sys
scoreboard players operation #twice_x mtn.sys += #ax mtn.sys
scoreboard players operation #az mtn.sys = #dz mtn.sys
execute if score #az mtn.sys matches ..-1 run scoreboard players operation #az mtn.sys *= #negative mtn.sys
scoreboard players operation #twice_z mtn.sys = #az mtn.sys
scoreboard players operation #twice_z mtn.sys += #az mtn.sys
execute if score #dx mtn.sys matches 1.. if score #dz mtn.sys matches ..-1 run scoreboard players set #arrow mtn.sys 1
execute if score #dx mtn.sys matches 1.. if score #dz mtn.sys matches 1.. run scoreboard players set #arrow mtn.sys 3
execute if score #dx mtn.sys matches ..-1 if score #dz mtn.sys matches 1.. run scoreboard players set #arrow mtn.sys 5
execute if score #dx mtn.sys matches ..-1 if score #dz mtn.sys matches ..-1 run scoreboard players set #arrow mtn.sys 7
execute if score #ax mtn.sys > #twice_z mtn.sys if score #dx mtn.sys matches 1.. run scoreboard players set #arrow mtn.sys 2
execute if score #ax mtn.sys > #twice_z mtn.sys if score #dx mtn.sys matches ..-1 run scoreboard players set #arrow mtn.sys 6
execute if score #az mtn.sys > #twice_x mtn.sys if score #dz mtn.sys matches 1.. run scoreboard players set #arrow mtn.sys 4
execute if score #az mtn.sys > #twice_x mtn.sys if score #dz mtn.sys matches ..-1 run scoreboard players set #arrow mtn.sys 0
execute if score #ax mtn.sys matches ..2 if score #az mtn.sys matches ..2 run scoreboard players set #arrow mtn.sys 8
$data modify storage mtnpc:radar pin set value {id:$(id)}
$data modify storage mtnpc:radar pin.y set from storage mtnpc:radar grid.y[$(z)]
execute store result storage mtnpc:radar pin.dir int 1 run scoreboard players get #arrow mtn.sys
$data modify storage mtnpc:radar pin.u set from storage mtnpc:radar grid.north[$(x)]
execute if entity @e[type=minecraft:text_display,tag=mtn.screen_map_north,limit=1] run function mtnpc:screen/radar/north with storage mtnpc:radar pin
$data modify storage mtnpc:radar pin.u set from storage mtnpc:radar grid.east[$(x)]
execute if entity @e[type=minecraft:text_display,tag=mtn.screen_map_east,limit=1] run function mtnpc:screen/radar/east with storage mtnpc:radar pin
