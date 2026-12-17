execute if score #north mtn.strength matches 1 run return run tellraw @s {"translate":"minetide.text.0b1c15a2d729","fallback":"本队本局已解锁力量 I。","color":"gold"}
execute unless score #north mtn.diamond matches 3.. run return run function mtnpc:market/short_diamond
scoreboard players remove #north mtn.diamond 3
scoreboard players set #north mtn.strength 1
function mtnpc:perks/refresh
tellraw @a[team=mt_north] {"translate":"minetide.shaft.variant.text.44f919b550ae","fallback":"青队已解锁力量 I，全队生效至本局结束。","color":"green"}
