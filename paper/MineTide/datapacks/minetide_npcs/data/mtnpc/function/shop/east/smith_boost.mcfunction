execute if score #east mtn.smith_boost matches 1 run return run tellraw @s {"translate":"minetide.text.a49c004856a2","fallback":"本队本局已解锁铁匠升级。","color":"gold"}
execute unless score #east mtn.diamond matches 5.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.diamond 5
scoreboard players set #east mtn.smith_boost 1
function mtnpc:perks/refresh
tellraw @a[team=mt_east] {"translate":"minetide.text.1018291589d5","fallback":"橙队已解锁铁匠升级，全队生效至本局结束。","color":"green"}
