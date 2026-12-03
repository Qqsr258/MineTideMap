$execute unless data storage mtgame:personal p$(id).items run return 0
function mtgame:marker/clear_loose
clear @s
kill @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1]
summon minecraft:armor_stand ~ ~ ~ {Tags:["mtg.bag_stage"],Marker:1b,Invisible:1b,NoGravity:1b,HandDropChances:[0f,0f]}
$execute if data storage mtgame:personal p$(id).items[{Slot:0b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:0b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:0b}] run item replace entity @s hotbar.0 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:1b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:1b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:1b}] run item replace entity @s hotbar.1 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:2b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:2b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:2b}] run item replace entity @s hotbar.2 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:3b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:3b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:3b}] run item replace entity @s hotbar.3 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:4b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:4b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:4b}] run item replace entity @s hotbar.4 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:5b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:5b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:5b}] run item replace entity @s hotbar.5 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:6b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:6b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:6b}] run item replace entity @s hotbar.6 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:7b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:7b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:7b}] run item replace entity @s hotbar.7 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:8b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:8b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:8b}] run item replace entity @s hotbar.8 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:9b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:9b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:9b}] run item replace entity @s inventory.0 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:10b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:10b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:10b}] run item replace entity @s inventory.1 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:11b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:11b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:11b}] run item replace entity @s inventory.2 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:12b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:12b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:12b}] run item replace entity @s inventory.3 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:13b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:13b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:13b}] run item replace entity @s inventory.4 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:14b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:14b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:14b}] run item replace entity @s inventory.5 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:15b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:15b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:15b}] run item replace entity @s inventory.6 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:16b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:16b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:16b}] run item replace entity @s inventory.7 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:17b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:17b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:17b}] run item replace entity @s inventory.8 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:18b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:18b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:18b}] run item replace entity @s inventory.9 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:19b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:19b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:19b}] run item replace entity @s inventory.10 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:20b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:20b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:20b}] run item replace entity @s inventory.11 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:21b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:21b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:21b}] run item replace entity @s inventory.12 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:22b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:22b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:22b}] run item replace entity @s inventory.13 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:23b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:23b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:23b}] run item replace entity @s inventory.14 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:24b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:24b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:24b}] run item replace entity @s inventory.15 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:25b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:25b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:25b}] run item replace entity @s inventory.16 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:26b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:26b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:26b}] run item replace entity @s inventory.17 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:27b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:27b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:27b}] run item replace entity @s inventory.18 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:28b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:28b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:28b}] run item replace entity @s inventory.19 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:29b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:29b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:29b}] run item replace entity @s inventory.20 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:30b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:30b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:30b}] run item replace entity @s inventory.21 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:31b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:31b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:31b}] run item replace entity @s inventory.22 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:32b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:32b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:32b}] run item replace entity @s inventory.23 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:33b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:33b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:33b}] run item replace entity @s inventory.24 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:34b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:34b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:34b}] run item replace entity @s inventory.25 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:35b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:35b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:35b}] run item replace entity @s inventory.26 from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:100b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:100b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:100b}] run item replace entity @s armor.feet from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:101b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:101b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:101b}] run item replace entity @s armor.legs from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:102b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:102b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:102b}] run item replace entity @s armor.chest from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:103b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:103b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:103b}] run item replace entity @s armor.head from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
$execute if data storage mtgame:personal p$(id).items[{Slot:-106b}] run data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems[0] set from storage mtgame:personal p$(id).items[{Slot:-106b}]
$execute if data storage mtgame:personal p$(id).items[{Slot:-106b}] run item replace entity @s weapon.offhand from entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] weapon.mainhand
data modify entity @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1] HandItems set value [{},{}]
kill @e[type=minecraft:armor_stand,tag=mtg.bag_stage,distance=..0.1,limit=1]
$function mtgame:kit/xp with storage mtgame:personal p$(id)
$data remove storage mtnpc:orders entries.p$(id)
$execute if data storage mtgame:personal p$(id).order run data modify storage mtnpc:orders entries.p$(id) set from storage mtgame:personal p$(id).order
scoreboard players reset @s mtn.job
$execute if data storage mtgame:personal p$(id).job store result score @s mtn.job run data get storage mtgame:personal p$(id).job
scoreboard players reset @s mtn.time
$execute if data storage mtgame:personal p$(id).time store result score @s mtn.time run data get storage mtgame:personal p$(id).time
scoreboard players reset @s mtn.kind
$execute if data storage mtgame:personal p$(id).kind store result score @s mtn.kind run data get storage mtgame:personal p$(id).kind
scoreboard players reset @s mtn.price
$execute if data storage mtgame:personal p$(id).price store result score @s mtn.price run data get storage mtgame:personal p$(id).price
$data remove storage mtgame:personal p$(id)
tag @s remove mtg.kitted
tag @s remove mtg.settled
tag @s remove mtg.inventory_v2
tag @s remove mtg.inventory_checked
scoreboard players reset @s mtg.deaths
scoreboard players reset @s mtg.revive
tag @s remove mtg.down
execute in minecraft:overworld run spawnpoint @s 40 140 24 180
function mtgame:lobby/return
