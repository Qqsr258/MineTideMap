execute if score #east mtn.resistance matches 1 run return run tellraw @s {"translate":"minetide.text.67b41b375d03","fallback":"本队本局已解锁抗性提升 I。","color":"gold"}
execute unless score #east mtn.diamond matches 2.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.diamond 2
scoreboard players set #east mtn.resistance 1
function mtnpc:perks/refresh
tellraw @a[team=mt_east] {"translate":"minetide.text.845351632ba2","fallback":"东翼已解锁抗性提升 I，全队生效至本局结束。","color":"green"}
