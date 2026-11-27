execute if score #east mtn.strength matches 1 run return run tellraw @s {"translate":"minetide.text.0b1c15a2d729","fallback":"本队本局已解锁力量 I。","color":"gold"}
execute unless score #east mtn.diamond matches 3.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.diamond 3
scoreboard players set #east mtn.strength 1
function mtnpc:perks/refresh
tellraw @a[team=mt_east] {"translate":"minetide.text.b52dce719968","fallback":"东翼已解锁力量 I，全队生效至本局结束。","color":"green"}
