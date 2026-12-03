scoreboard players set #market_tick mtn.sys 0
execute as @a[tag=!mtn.items_v3] run function mtnpc:localize/inventory
execute as @a[team=mt_north,scores={mtn.job=2}] run scoreboard players set @s mtn.job 1
execute as @a[team=mt_east,scores={mtn.job=1}] run scoreboard players set @s mtn.job 2
function mtnpc:perks/refresh
