scoreboard players set #beam mtn.sys 0
execute at @e[type=minecraft:warden,tag=mtn.watch,limit=1,sort=nearest] positioned ~ ~1.6 ~ facing entity @s eyes run function mtnpc:watch/beam
playsound minecraft:entity.warden.sonic_boom hostile @s ~ ~ ~ 1 1
damage @s 6 minecraft:sonic_boom by @e[type=minecraft:warden,tag=mtn.watch,limit=1,sort=nearest]
