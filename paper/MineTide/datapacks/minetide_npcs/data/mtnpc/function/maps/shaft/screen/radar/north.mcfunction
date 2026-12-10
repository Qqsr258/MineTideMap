$execute unless entity @e[type=minecraft:text_display,tag=mtn.pin_north_$(id),limit=1] run summon minecraft:text_display $(u) $(y) 121.93 {Tags:["mtn.wave_pin","mtn.pin_north_$(id)"],Rotation:[180f,0f],billboard:"fixed",alignment:"center",background:0,shadow:1b,brightness:{block:15,sky:15},transformation:{scale:[0.46360f,0.46360f,1f],translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$execute as @e[type=minecraft:text_display,tag=mtn.pin_north_$(id),limit=1] unless score @s mtn.sys matches $(dir) run data modify entity @s text set from storage mtnpc:radar icons[$(dir)]
$scoreboard players set @e[type=minecraft:text_display,tag=mtn.pin_north_$(id),limit=1] mtn.sys $(dir)
$tag @e[type=minecraft:text_display,tag=mtn.pin_north_$(id),limit=1] remove mtn.pin_old
