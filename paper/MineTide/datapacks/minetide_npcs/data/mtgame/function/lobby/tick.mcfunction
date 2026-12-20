tag @a[tag=mtg.unready,tag=!mtg.play] remove mtg.unready
execute as @a[team=] run team join mt_neutral @s
execute unless score #phase mtg.match matches 3 as @a[tag=mtg.preparing] run function mtgame:vitals/ready
execute if score #phase mtg.match matches 0 as @a[tag=mtg.member,tag=!mtedit.editor,tag=!mttut.watching,gamemode=spectator] run function mtgame:lobby/return
execute as @a[tag=mtg.member,tag=!mtg.kitted,tag=!mtg.preparing,tag=!mtg.duel,tag=!mttut.watching,gamemode=adventure,x=0,y=139,z=0,dx=100,dy=26,dz=96] unless data entity @s active_effects[{id:"minecraft:saturation"}] run effect give @s saturation 5 0 true
execute if loaded 11 140 4 unless block 11 140 4 lectern[has_book=true] run function mtgame:lobby/place_rulebook
execute unless score #wavegap mtg.match = #book_gap mtg.match if loaded 11 140 4 run function mtgame:lobby/book_interval
execute as @a[tag=!mtg.seen] at @s if dimension minecraft:overworld run function mtgame:lobby/welcome
execute as @a[tag=!mtg.member,gamemode=!creative,gamemode=!spectator] at @s if dimension minecraft:overworld if entity @s[x=0,y=64,z=0,dx=127,dy=63,dz=127] run function mtgame:lobby/enroll
execute as @a[tag=!mtg.member,gamemode=!creative,gamemode=!spectator,x=0,y=139,z=0,dx=100,dy=26,dz=96] at @s if dimension minecraft:overworld run function mtgame:lobby/enroll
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
execute if score #phase mtg.match matches 1 as @a[tag=mtg.member,tag=mtg.watch,tag=!mttut.watching,gamemode=!spectator] run function mtgame:lobby/view
execute unless score #phase mtg.match matches 0 as @a[tag=mtg.member,tag=!mtg.play,tag=!mtg.watch] at @s run function mtgame:lobby/contain
execute if score #phase mtg.match matches 0 as @a[tag=mtg.member] at @s run function mtgame:lobby/contain
execute if score #phase mtg.match matches 3 if score #op mtg.match matches 1 as @a[tag=mtg.member] at @s run function mtgame:lobby/contain
execute if score #phase mtg.match matches 0 as @a[tag=mtg.member,gamemode=adventure,tag=!mtg.duel] at @s run function mtgame:lobby/pads
