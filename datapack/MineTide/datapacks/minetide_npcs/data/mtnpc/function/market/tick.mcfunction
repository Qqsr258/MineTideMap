scoreboard players add #market_tick mtn.sys 1
execute if score #gui mtn.sys matches 1.. run scoreboard players remove #gui mtn.sys 1
execute if score #market_tick mtn.sys matches 10.. run function mtnpc:market/service
execute unless score #gui mtn.sys matches 1.. as @a[scores={mtn.open=1..}] at @s run function mtnpc:ui/text
execute as @a[scores={mtn.buy=1..}] at @s run function mtnpc:ui/trigger
