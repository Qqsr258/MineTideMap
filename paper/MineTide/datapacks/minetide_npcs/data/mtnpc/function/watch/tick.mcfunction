execute as @a[tag=mtg.kitted,tag=mtg.play,tag=!mtg.down,gamemode=!creative,gamemode=!spectator] at @s if dimension minecraft:overworld if predicate mtnpc:mine_height positioned ~ 78 ~ if entity @e[type=minecraft:warden,tag=mtn.watch,distance=..22,limit=1] unless entity @s[nbt={Health:0.0f}] run tag @s add mtn.in
execute store result score #occupants mtn.sys if entity @a[tag=mtn.in]
execute if score #sonic_cd mtn.sys matches 1.. run scoreboard players remove #sonic_cd mtn.sys 1
execute if score #occupants mtn.sys matches 1.. run scoreboard players operation #anger mtn.sys += #occupants mtn.sys
execute if score #anger mtn.sys matches 301.. run scoreboard players set #anger mtn.sys 300
execute if score #occupants mtn.sys matches 0 if score #anger mtn.sys matches 1.. run function mtnpc:watch/decay
execute if score #occupants mtn.sys matches 1.. at @e[type=minecraft:warden,tag=mtn.watch,limit=1,sort=nearest] run function mtnpc:watch/sensed
execute if score #occupants mtn.sys matches 0 if score #watch_fx mtn.sys matches 1.. run scoreboard players set #watch_fx mtn.sys 0
execute if score #occupants mtn.sys matches 1.. if score #anger mtn.sys matches 300 if score #sonic_cd mtn.sys matches 0 run function mtnpc:watch/volley
execute if score #anger mtn.sys matches 1.. at @e[type=minecraft:warden,tag=mtn.watch,limit=1,sort=nearest] run function mtnpc:watch/charge
execute if score #anger mtn.sys matches 0 if entity 9809e5f1-83f4-507e-baaf-2ef6f63222ad run kill 9809e5f1-83f4-507e-baaf-2ef6f63222ad
