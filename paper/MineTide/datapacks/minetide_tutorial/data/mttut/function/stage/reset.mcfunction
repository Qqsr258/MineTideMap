kill @e[tag=mttut.actor]
kill @e[type=minecraft:item,x=188,y=135,z=13,dx=166,dy=16,dz=28]
setblock 203 141 31 minecraft:deepslate_iron_ore
setblock 206 141 31 minecraft:deepslate_gold_ore
setblock 209 141 30 minecraft:deepslate_emerald_ore
fill 276 140 26 276 142 29 minecraft:air
fill 276 140 31 276 142 34 minecraft:iron_bars
setblock 274 142 25 minecraft:waxed_copper_bulb[lit=true]
setblock 278 142 25 minecraft:waxed_copper_bulb[lit=true]
setblock 276 144 29 minecraft:waxed_copper_bulb[lit=true]
setblock 276 144 30 minecraft:waxed_copper_bulb[lit=true]
setblock 276 144 31 minecraft:waxed_copper_bulb[lit=false]
setblock 278 142 35 minecraft:waxed_copper_bulb[lit=false]
execute as bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 if entity @s[type=!minecraft:item_display] run kill @s
execute unless entity bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 run summon minecraft:item_display 196.6 143.02 22.0 {UUID:[I;-1111106980,-2017437648,-1194584701,-1438795303],Tags:["mttut.cam"],Invulnerable:1b,teleport_duration:2}
data modify entity bdc5da5c-87c0-5830-b8cc-1583aa3db9d9 teleport_duration set value 2
summon minecraft:warden 195.8 141.0 28.5 {Tags:["mttut.actor","mttut.warden"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Rotation:[-90f,0f]}
summon minecraft:armor_stand 203.0 140.0 29.6 {Tags:["mttut.actor","mttut.orange_miner"],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,Rotation:[0f,0f],HandItems:[{id:"minecraft:iron_pickaxe",count:1},{}],ArmorItems:[{id:"minecraft:leather_boots",count:1,components:{"minecraft:dyed_color":{rgb:16351261}}},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:dyed_color":{rgb:16351261}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:16351261}}},{id:"minecraft:leather_helmet",count:1,components:{"minecraft:dyed_color":{rgb:16351261}}}],Pose:{RightArm:[-40f,0f,8f],LeftArm:[-10f,0f,-10f]}}
summon minecraft:armor_stand 204.5 143.0 32.5 {Tags:["mttut.actor","mttut.s1_pursuer"],NoGravity:1b,Invulnerable:1b,ShowArms:1b,NoBasePlate:1b,Rotation:[15f,12f],HandItems:[{id:"minecraft:iron_axe",count:1},{}],ArmorItems:[{id:"minecraft:iron_boots",count:1},{id:"minecraft:leather_leggings",count:1,components:{"minecraft:dyed_color":{rgb:16351261}}},{id:"minecraft:leather_chestplate",count:1,components:{"minecraft:dyed_color":{rgb:16351261}}},{id:"minecraft:iron_helmet",count:1}],Pose:{Head:[12f,0f,0f],RightArm:[-25f,0f,10f],LeftArm:[-12f,0f,-8f]}}
summon minecraft:villager 315.5 140.0 22.5 {Tags:["mttut.actor","mttut.smith"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Rotation:[0f,0f],VillagerData:{"type":"minecraft:plains","profession":"minecraft:weaponsmith","level":5}}
summon minecraft:villager 322.5 140.0 22.5 {Tags:["mttut.actor","mttut.merchant"],NoAI:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,PersistenceRequired:1b,Rotation:[0f,0f],VillagerData:{"type":"minecraft:plains","profession":"minecraft:armorer","level":5}}
