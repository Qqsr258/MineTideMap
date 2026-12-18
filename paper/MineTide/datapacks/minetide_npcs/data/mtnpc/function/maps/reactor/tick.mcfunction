execute in minecraft:overworld run function mtnpc:stations/restrict
scoreboard players add #pulse mtn.sys 1
execute if score #pulse mtn.sys matches 20.. in minecraft:overworld run function mtnpc:stations
execute as @a[scores={mtn.job=1..2,mtn.time=1..}] at @s run function mtnpc:forge/work
execute as @a[scores={mtn.cool=1..}] run scoreboard players remove @s mtn.cool 1
execute in minecraft:overworld run function mtnpc:forge/tick
function mtnpc:mace/migrate
function mtnpc:recall/tick
function mtnpc:blink/tick
execute in minecraft:overworld run function mtnpc:escape/tick
function mtnpc:item_hud/tick
execute in minecraft:overworld run function mtnpc:wind/tick
tag @a[tag=mtn.in] remove mtn.in
execute if score #phase mtg.match matches 1 in minecraft:overworld run function mtnpc:watch/tick
execute unless score #phase mtg.match matches 1 if score #anger mtn.sys matches 1.. in minecraft:overworld run function mtnpc:watch/reset
function mtnpc:market/tick
