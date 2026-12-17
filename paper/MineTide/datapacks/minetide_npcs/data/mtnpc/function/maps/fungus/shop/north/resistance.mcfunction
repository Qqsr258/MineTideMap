execute if score #north mtn.resistance matches 1 run return run tellraw @s {"translate":"minetide.text.67b41b375d03","fallback":"本队本局已解锁抗性提升 I。","color":"gold"}
execute unless score #north mtn.diamond matches 2.. run return run function mtnpc:market/short_diamond
scoreboard players remove #north mtn.diamond 2
scoreboard players set #north mtn.resistance 1
function mtnpc:perks/refresh
tellraw @a[team=mt_north] {"translate":"minetide.shaft.variant.text.4fb52d11b870","fallback":"青队已解锁抗性提升 I，全队生效至本局结束。","color":"green"}
