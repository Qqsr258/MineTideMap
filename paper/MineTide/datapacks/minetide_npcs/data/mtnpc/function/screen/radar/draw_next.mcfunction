function mtnpc:screen/radar/draw with storage mtnpc:radar queue[0]
data remove storage mtnpc:radar queue[0]
execute if data storage mtnpc:radar queue[0] run function mtnpc:screen/radar/draw_next
