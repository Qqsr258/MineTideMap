execute unless function mtnpc:items/empty run return run tellraw @s {"translate":"minetide.text.d656f4618491","fallback":"装备已安全寄存。腾出一格背包后右键取回。","color":"gold","italic":false}
execute if score @s mtn.kind matches 14 run function mtnpc:forge/check_old_bow
execute store result storage mtnpc:work args.id int 1 run scoreboard players get @s mtn.id
scoreboard players operation #kind mtn.sys = @s mtn.kind
execute if score @s mtn.time matches -2 run scoreboard players set #kind mtn.sys 0
scoreboard players set #modified mtn.sys 0
scoreboard players set #given mtn.sys 0
scoreboard players set #rework mtn.sys 0
execute as @e[type=minecraft:armor_stand,tag=mtn.stage,distance=..0.05] run function mtnpc:forge/clear_stage
execute summon minecraft:armor_stand run function mtnpc:forge/stage
execute if score #modified mtn.sys matches 1 store result score #given mtn.sys run function mtnpc:forge/return_slot
execute as @e[type=minecraft:armor_stand,tag=mtn.stage,distance=..0.05] run function mtnpc:forge/clear_stage
execute unless score #given mtn.sys matches 1 run return run tellraw @s {"translate":"minetide.text.db9977020de8","fallback":"订单仍在，稍后可再来领取。","color":"gold","italic":false}
execute if score #rework mtn.sys matches 1 run function mtach:journal/rework
execute if score #kind mtn.sys matches 9..18 if data storage mtnpc:work item{id:"minecraft:diamond_pickaxe"} if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:fortune" if data storage mtnpc:work item.components."minecraft:enchantments".levels."minecraft:efficiency" run function mtach:journal/tools
execute if score #kind mtn.sys matches 11 if data storage mtnpc:work item.components."minecraft:enchantments".levels{"minecraft:protection":4} run function mtach:journal/perfectionist
function mtnpc:forge/finish with storage mtnpc:work args
execute if score @s mtn.id = #north_owner mtn.sys run function mtnpc:forge/release_north
execute if score @s mtn.id = #east_owner mtn.sys run function mtnpc:forge/release_east
scoreboard players reset @s mtn.job
scoreboard players reset @s mtn.kind
scoreboard players reset @s mtn.time
scoreboard players reset @s mtn.price
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.2
tellraw @s {"translate":"minetide.text.fc9994296b89","fallback":"装备已交付。","color":"green","italic":false}
