execute as 1e79c17b-39a0-592f-b436-7fbd3d4ce20c at @s if dimension minecraft:overworld if entity @s[type=minecraft:villager,tag=!mtn.ui_only] run function mtnpc:stations/restrict_smith
execute as 1e79c17b-39a0-592f-b436-7fbd3d4ce20c unless data entity @s VillagerData{profession:"minecraft:weaponsmith",level:6} run function mtnpc:stations/restrict_smith
execute as 015bc070-587b-5434-b31a-e52b0f731368 at @s if dimension minecraft:overworld if entity @s[type=minecraft:villager,tag=!mtn.ui_only] run function mtnpc:stations/restrict_shop
execute as @e[tag=mtn.click_north,type=minecraft:interaction,nbt={attack:{}}] on attacker at @s run function mtnpc:forge/left_north
execute as @e[tag=mtn.click_north,type=minecraft:interaction,nbt={attack:{}}] run data remove entity @s attack
execute as 3f149254-cba6-5400-803a-b73359e46836 at @s if dimension minecraft:overworld if entity @s[type=minecraft:villager,tag=!mtn.ui_only] run function mtnpc:stations/restrict_smith
execute as 3f149254-cba6-5400-803a-b73359e46836 unless data entity @s VillagerData{profession:"minecraft:weaponsmith",level:6} run function mtnpc:stations/restrict_smith
execute as f049138d-98b7-5e81-8e64-cf4c4cd6636b at @s if dimension minecraft:overworld if entity @s[type=minecraft:villager,tag=!mtn.ui_only] run function mtnpc:stations/restrict_shop
execute as @e[tag=mtn.click_east,type=minecraft:interaction,nbt={attack:{}}] on attacker at @s run function mtnpc:forge/left_east
execute as @e[tag=mtn.click_east,type=minecraft:interaction,nbt={attack:{}}] run data remove entity @s attack
