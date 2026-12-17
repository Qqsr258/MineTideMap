execute if score #active mt.maps matches 3 run return 0
schedule function mtnpc:screen/radar/refresh 5t replace
tag @e[type=minecraft:text_display,tag=mtn.wave_pin] add mtn.pin_old
data modify storage mtnpc:radar cells set value {}
data modify storage mtnpc:radar queue set value []
execute if score #active mt.wave matches 1 as @e[tag=mt_tide,nbt={DeathTime:0s}] run function mtnpc:screen/radar/sample
execute if data storage mtnpc:radar queue[0] run function mtnpc:screen/radar/draw_next
kill @e[type=minecraft:text_display,tag=mtn.pin_old]
