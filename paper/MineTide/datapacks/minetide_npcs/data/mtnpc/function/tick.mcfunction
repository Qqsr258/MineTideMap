execute in minecraft:overworld run function mtnpc:stations/restrict
scoreboard players add #pulse mtn.sys 1
execute if score #pulse mtn.sys matches 20.. in minecraft:overworld run function mtnpc:stations
execute as @a[scores={mtn.job=1..2,mtn.time=1..}] at @s run function mtnpc:forge/work
execute as @a[scores={mtn.cool=1..}] run scoreboard players remove @s mtn.cool 1
execute in minecraft:overworld run function mtnpc:forge/tick
execute as @a if items entity @s weapon.mainhand minecraft:mace[minecraft:custom_data~{mt_mace_leap:1b},!minecraft:use_remainder|!minecraft:consumable] run function mtnpc:mace/mainhand
execute as @a if items entity @s weapon.offhand minecraft:mace[minecraft:custom_data~{mt_mace_leap:1b},!minecraft:use_remainder|!minecraft:consumable] run function mtnpc:mace/weapon_offhand
function mtnpc:recall/tick
tag @a[tag=mtn.in] remove mtn.in
execute if score #phase mtg.match matches 1 in minecraft:overworld run function mtnpc:watch/tick
execute unless score #phase mtg.match matches 1 if score #anger mtn.sys matches 1.. in minecraft:overworld run function mtnpc:watch/reset
function mtnpc:market/tick
