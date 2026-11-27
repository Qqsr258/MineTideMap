execute if score #east mtn.backpack matches 1 run return run tellraw @s {"translate":"minetide.text.683c50cf9149","fallback":"本队本局已解锁背包升级。","color":"gold"}
execute unless score #east mtn.diamond matches 4.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.diamond 4
scoreboard players set #east mtn.backpack 1
function mtnpc:perks/refresh
tag @a[team=mt_east] add mtg.redraw_weight
tellraw @a[team=mt_east] {"translate":"minetide.text.007b4c3a140a","fallback":"东翼已解锁背包升级，全队生效至本局结束。","color":"green"}
