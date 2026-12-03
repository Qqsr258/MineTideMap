data merge entity @s {Invisible:1b,Marker:1b,NoGravity:1b,Tags:["mtn.stage"],HandItems:[{},{}],HandDropChances:[0f,0f]}
function mtnpc:forge/read with storage mtnpc:work args
execute unless items entity @s weapon.mainhand * run return 0
execute if score #kind mtn.sys matches 0 run return run scoreboard players set #modified mtn.sys 1
execute if score #kind mtn.sys matches 14 if items entity @s weapon.mainhand minecraft:crossbow[minecraft:enchantments~[{enchantments:"minecraft:power",levels:1},{enchantments:"minecraft:quick_charge",levels:2}]] run return run scoreboard players set #modified mtn.sys 1
execute if score #kind mtn.sys matches 14 unless items entity @s weapon.mainhand minecraft:crossbow run return run scoreboard players set #modified mtn.sys 1
execute if score #kind mtn.sys matches 5 unless items entity @s weapon.mainhand #mtnpc:diamond_melee run return run scoreboard players set #modified mtn.sys 1
execute if score #kind mtn.sys matches 9..16 run return run function mtnpc:forge/apply_current
execute if score #kind mtn.sys matches 17 run return run function mtnpc:forge/apply_mace_leap
execute if score #kind mtn.sys matches 1 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/sword
execute if score #kind mtn.sys matches 2 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/pick
execute if score #kind mtn.sys matches 3 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/armor
execute if score #kind mtn.sys matches 4 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/diamond_armor
execute if score #kind mtn.sys matches 5 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/diamond_melee
execute if score #kind mtn.sys matches 6 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/diamond_pick_both
execute if score #kind mtn.sys matches 7 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/diamond_pick_efficiency
execute if score #kind mtn.sys matches 8 store success score #modified mtn.sys run item modify entity @s weapon.mainhand mtnpc:forge/diamond_pick_fortune
