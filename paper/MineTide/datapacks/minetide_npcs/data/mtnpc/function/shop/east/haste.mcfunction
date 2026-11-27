execute if score #east mtn.haste matches 1 run return run tellraw @s {"translate":"minetide.text.2cb902cac360","fallback":"本队本局已解锁急迫 I。","color":"gold"}
execute unless score #east mtn.diamond matches 2.. run return run function mtnpc:market/short_diamond
scoreboard players remove #east mtn.diamond 2
scoreboard players set #east mtn.haste 1
function mtnpc:perks/refresh
tellraw @a[team=mt_east] {"translate":"minetide.text.7874f37ed673","fallback":"东翼已解锁急迫 I，全队生效至本局结束。","color":"green"}
