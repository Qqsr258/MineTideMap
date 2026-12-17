execute if score #north mtn.vitality matches 1 run return run tellraw @s {"translate":"minetide.text.db84ea859c35","fallback":"本队本局已解锁生命上限升级。","color":"gold"}
execute unless score #north mtn.diamond matches 5.. run return run function mtnpc:market/short_diamond
scoreboard players remove #north mtn.diamond 5
scoreboard players set #north mtn.vitality 1
function mtnpc:perks/refresh
tellraw @a[team=mt_north] {"translate":"minetide.shaft.variant.text.21a4c774d8d9","fallback":"青队已解锁生命上限升级，全队生效至本局结束。","color":"green"}
