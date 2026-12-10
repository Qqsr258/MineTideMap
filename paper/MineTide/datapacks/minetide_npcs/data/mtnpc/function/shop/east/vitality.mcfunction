execute if score #east mtn.vitality matches 1 run return run tellraw @s {"translate":"minetide.text.db84ea859c35","fallback":"本队本局已解锁生命上限升级。","color":"gold"}
execute unless score #east mtn.diamond matches 5.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.diamond 5
scoreboard players set #east mtn.vitality 1
function mtnpc:perks/refresh
tellraw @a[team=mt_east] {"translate":"minetide.text.9f5dcf78279f","fallback":"橙队已解锁生命上限升级，全队生效至本局结束。","color":"green"}
