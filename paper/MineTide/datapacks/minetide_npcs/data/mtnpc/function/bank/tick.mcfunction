execute unless score #match mtn.sys matches 1 run return 0
execute as @a[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,team=mt_north,gamemode=!spectator,scores={mtg.deaths=0}] at @s if predicate mtnpc:bank/north_pad if block ~ ~-1 ~ minecraft:cyan_concrete run function mtnpc:bank/deposit_north
execute as @a[tag=mtg.play,tag=mtg.kitted,tag=!mtg.down,team=mt_east,gamemode=!spectator,scores={mtg.deaths=0}] at @s if predicate mtnpc:bank/east_pad if block ~ ~-1 ~ minecraft:orange_concrete run function mtnpc:bank/deposit_east
