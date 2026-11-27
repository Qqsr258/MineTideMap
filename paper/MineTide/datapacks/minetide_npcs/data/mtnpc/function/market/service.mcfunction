scoreboard players set #market_tick mtn.sys 0
execute as @a[tag=!mtn.items_v3] run function mtnpc:localize/inventory
execute as @a[team=mt_north,scores={mtn.job=2}] run scoreboard players set @s mtn.job 1
execute if score #match mtn.sys matches 1 as @a[tag=mtg.kitted,team=mt_north,gamemode=!spectator] at @s if predicate mtnpc:bank/north_pad if block ~ ~-1 ~ minecraft:cyan_concrete if predicate mtnpc:bank/sneaking run function mtnpc:bank/deposit_north
execute as @a[team=mt_east,scores={mtn.job=1}] run scoreboard players set @s mtn.job 2
execute if score #match mtn.sys matches 1 as @a[tag=mtg.kitted,team=mt_east,gamemode=!spectator] at @s if predicate mtnpc:bank/east_pad if block ~ ~-1 ~ minecraft:orange_concrete if predicate mtnpc:bank/sneaking run function mtnpc:bank/deposit_east
function mtnpc:perks/refresh
