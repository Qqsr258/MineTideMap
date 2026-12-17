execute if score #north mtn.backpack matches 1 run return run tellraw @s {"translate":"minetide.text.683c50cf9149","fallback":"本队本局已解锁背包升级。","color":"gold"}
execute unless score #north mtn.diamond matches 4.. run return run function mtnpc:market/short_diamond
scoreboard players remove #north mtn.diamond 4
scoreboard players set #north mtn.backpack 1
function mtnpc:perks/refresh
tag @a[team=mt_north] add mtg.redraw_weight
tellraw @a[team=mt_north] {"translate":"minetide.shaft.variant.text.b688479f58aa","fallback":"青队已解锁背包升级，全队生效至本局结束。","color":"green"}
