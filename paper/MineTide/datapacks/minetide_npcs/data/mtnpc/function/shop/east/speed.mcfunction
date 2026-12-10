execute if score #east mtn.speed matches 1 run return run tellraw @s {"translate":"minetide.text.21df95855430","fallback":"本队本局已解锁速度 I。","color":"gold"}
execute unless score #east mtn.diamond matches 3.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.diamond 3
scoreboard players set #east mtn.speed 1
function mtnpc:perks/refresh
tellraw @a[team=mt_east] {"translate":"minetide.text.f2927a42273e","fallback":"橙队已解锁速度 I，全队生效至本局结束。","color":"green"}
