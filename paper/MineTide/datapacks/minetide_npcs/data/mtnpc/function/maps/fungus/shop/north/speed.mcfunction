execute if score #north mtn.speed matches 1 run return run tellraw @s {"translate":"minetide.text.21df95855430","fallback":"本队本局已解锁速度 I。","color":"gold"}
execute unless score #north mtn.diamond matches 3.. run return run function mtnpc:market/short_diamond
scoreboard players remove #north mtn.diamond 3
scoreboard players set #north mtn.speed 1
function mtnpc:perks/refresh
tellraw @a[team=mt_north] {"translate":"minetide.shaft.variant.text.78173e42a34f","fallback":"青队已解锁速度 I，全队生效至本局结束。","color":"green"}
