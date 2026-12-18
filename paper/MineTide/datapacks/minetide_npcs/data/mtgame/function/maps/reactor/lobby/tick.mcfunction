execute as @a[team=] run team join mt_neutral @s
execute unless score #phase mtg.match matches 3 as @a[tag=mtg.preparing] run function mtgame:vitals/ready
execute as @a[tag=mtg.member,tag=!mtg.preparing,x=29,y=139,z=13,dx=22,dy=10,dz=22] at @s if dimension minecraft:overworld unless data entity @s active_effects[{id:"minecraft:saturation"}] run effect give @s minecraft:saturation 30 0 true
execute unless score #room mtg.match matches 2 if loaded 29 140 13 if loaded 29 140 24 if loaded 29 140 35 if loaded 40 140 13 if loaded 40 140 24 if loaded 40 140 35 if loaded 51 140 13 if loaded 51 140 24 if loaded 51 140 35 run function mtgame:lobby/build
execute if loaded 46 139 33 if block 46 139 33 minecraft:white_concrete run fill 45 139 33 47 139 33 minecraft:spruce_planks
execute if loaded 46 140 34 unless block 46 140 34 minecraft:chiseled_tuff_bricks run setblock 46 140 34 minecraft:chiseled_tuff_bricks
execute if loaded 46 141 34 unless block 46 141 34 minecraft:polished_blackstone_button run setblock 46 141 34 minecraft:polished_blackstone_button[face=floor,facing=north]
execute if score #room mtg.match matches 2 unless score #panels mtg.match matches 5 if loaded 29 140 13 if loaded 29 140 24 if loaded 29 140 35 if loaded 40 140 13 if loaded 40 140 24 if loaded 40 140 35 if loaded 51 140 13 if loaded 51 140 24 if loaded 51 140 35 run function mtgame:lobby/wall/install
execute if score #panels mtg.match matches 5 if loaded 50 143 24 run function mtgame:lobby/wall/refresh
execute if score #exhibit mtg.match matches 1.. run scoreboard players remove #exhibit mtg.match 1
execute unless score #exhibit mtg.match matches 1.. if score #panels mtg.match matches 5 if loaded 29 140 13 if loaded 29 140 24 if loaded 29 140 35 if loaded 40 140 13 if loaded 40 140 24 if loaded 40 140 35 if loaded 51 140 13 if loaded 51 140 24 if loaded 51 140 35 run function mtgame:lobby/wall/ensure
execute unless score #exhibit mtg.match matches 1.. if score #room mtg.match matches 2 if loaded 30 140 24 run function mtgame:lobby/exhibit
execute as @a[tag=!mtg.seen] at @s if dimension minecraft:overworld run function mtgame:lobby/welcome
execute as @a[tag=!mtg.member,gamemode=!creative,gamemode=!spectator] at @s if dimension minecraft:overworld if entity @s[x=-32,y=32,z=-32,dx=191,dy=94,dz=191] run function mtgame:lobby/enroll
execute as @a[tag=!mtg.member,gamemode=!creative,gamemode=!spectator,x=24,y=128,z=8,dx=32,dy=40,dz=32] at @s if dimension minecraft:overworld run function mtgame:lobby/enroll
execute if score #phase mtg.match matches 0 as @a[tag=mtg.play,scores={mtg.logout=1..}] run function mtgame:lobby/reselect
scoreboard players set @a[scores={mtg.logout=1..}] mtg.logout 0
tag @a[tag=mtg.host] remove mtg.host
scoreboard players enable @a mt.menu
scoreboard players enable @a[tag=mtg.member] mt.exit
scoreboard players remove @a[scores={mtg.confirm=1..}] mtg.confirm 1
execute as @a unless score @s mt.goal = @s mt.goal run scoreboard players set @s mt.goal -2147483648
scoreboard players enable @a mt.goal
execute as @a unless score @s mt.limit = @s mt.limit run scoreboard players set @s mt.limit -2147483648
scoreboard players enable @a mt.limit
execute as @a unless score @s mt.growth = @s mt.growth run scoreboard players set @s mt.growth -2147483648
scoreboard players enable @a mt.growth
execute as @a unless score @s mt.wavegap = @s mt.wavegap run scoreboard players set @s mt.wavegap -2147483648
scoreboard players enable @a mt.wavegap
execute as @a unless score @s mt.asym = @s mt.asym run scoreboard players set @s mt.asym -2147483648
scoreboard players enable @a mt.asym
execute as @a[scores={mt.menu=1..}] at @s run function mtgame:lobby/dispatch
scoreboard players set @a[scores={mt.menu=..-1}] mt.menu 0
execute as @a[scores={mt.exit=1..}] run function mtgame:lobby/practice_exit
scoreboard players set @a[scores={mt.exit=..-1}] mt.exit 0
execute as @a[scores={mt.goal=-2147483647..}] run function mtgame:lobby/setting/goal
execute as @a[scores={mt.limit=-2147483647..}] run function mtgame:lobby/setting/limit
execute as @a[scores={mt.growth=-2147483647..}] run function mtgame:lobby/setting/growth
execute as @a[scores={mt.wavegap=-2147483647..}] run function mtgame:lobby/setting/wavegap
execute as @a[scores={mt.asym=-2147483647..}] run function mtgame:lobby/setting/asym
execute if score #phase mtg.match matches 1 as @a[tag=mtg.member,tag=mtg.watch,gamemode=!spectator] run function mtgame:lobby/view
execute if score #phase mtg.match matches 0 as @a[tag=mtg.member,tag=mtg.watch,tag=!mtg.editor,tag=!mttut.watching,gamemode=spectator] run function mtgame:lobby/return
execute unless score #phase mtg.match matches 0 as @a[tag=mtg.member,tag=!mtg.play,tag=!mtg.watch] at @s run function mtgame:lobby/contain
execute if score #phase mtg.match matches 0 as @a[tag=mtg.member] at @s run function mtgame:lobby/contain
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1 as @a[tag=mtg.member] at @s run function mtgame:lobby/contain
execute as @a[tag=mtg.member,gamemode=!spectator,x=29,y=139,z=13,dx=22,dy=10,dz=22] at @s if dimension minecraft:overworld run function mtgame:lobby/pads
