execute unless score #phase mtg.match matches 1 run return run function mtnpc:wind/sleep
execute unless data storage mtnpc:wind flying[0] unless function mtnpc:wind/needed run return run function mtnpc:wind/sleep
scoreboard players set #awake mtn.wind_used 1
scoreboard players remove #service mtn.wind_used 1
execute if score #service mtn.wind_used matches ..0 run function mtnpc:wind/service
execute if data storage mtnpc:wind flying[0] run function mtnpc:wind/read
execute unless data storage mtnpc:wind flying[0] if entity @a[scores={mtn.wind_used=1..}] run function mtnpc:wind/read
data modify storage mtnpc:wind flying set value []
execute as @e[type=minecraft:wind_charge,x=-32,y=32,z=-32,dx=191,dy=94,dz=191] run function mtnpc:wind/track
scoreboard players reset @a[scores={mtn.wind_used=1..}] mtn.wind_used
