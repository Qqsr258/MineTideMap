data modify storage mtnpc:wind processed set value []
execute as @e[type=minecraft:allay,tag=mtn.wind_ear] if data entity @s listener.selector.event run function mtnpc:wind/heard
execute as @e[type=minecraft:allay,tag=mtn.wind_ear] if data entity @s listener.event run data modify entity @s listener set value {selector:{tick:-1L},event_delay:0}
