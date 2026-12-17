scoreboard objectives add mtn.open dummy
scoreboard objectives add mtn.view dummy
scoreboard objectives add mtn.page dummy
scoreboard objectives add mtn.iron dummy
scoreboard objectives add mtn.gold dummy
scoreboard objectives add mtn.diamond dummy
scoreboard objectives add mtn.emerald dummy
scoreboard objectives add mtn.speed dummy
scoreboard objectives add mtn.haste dummy
scoreboard objectives add mtn.strength dummy
scoreboard objectives add mtn.resistance dummy
scoreboard objectives add mtn.smith_boost dummy
scoreboard objectives add mtn.backpack dummy
scoreboard objectives add mtn.vitality dummy
scoreboard objectives add mtn.buy trigger
team add mt_north
team add mt_east
team add mt_neutral
team modify mt_north nametagVisibility never
team modify mt_east nametagVisibility never
team modify mt_neutral nametagVisibility never
team modify mt_north displayName {"translate":"minetide.shaft.variant.text.ac5a79de831b","fallback":"青队"}
team modify mt_east displayName {"translate":"minetide.text.498240a65f5a","fallback":"橙队"}
team modify mt_north color aqua
team modify mt_east color gold
scoreboard players add #north mtn.iron 0
scoreboard players add #north mtn.gold 0
scoreboard players add #north mtn.diamond 0
scoreboard players add #north mtn.emerald 0
scoreboard players add #north mtn.speed 0
scoreboard players add #north mtn.haste 0
scoreboard players add #north mtn.strength 0
scoreboard players add #north mtn.resistance 0
scoreboard players add #north mtn.smith_boost 0
scoreboard players add #north mtn.backpack 0
scoreboard players add #north mtn.vitality 0
scoreboard players add #east mtn.iron 0
scoreboard players add #east mtn.gold 0
scoreboard players add #east mtn.diamond 0
scoreboard players add #east mtn.emerald 0
scoreboard players add #east mtn.speed 0
scoreboard players add #east mtn.haste 0
scoreboard players add #east mtn.strength 0
scoreboard players add #east mtn.resistance 0
scoreboard players add #east mtn.smith_boost 0
scoreboard players add #east mtn.backpack 0
scoreboard players add #east mtn.vitality 0
execute unless score #match mtn.sys matches 0..1 run scoreboard players set #match mtn.sys 1
scoreboard players set @a[scores={mtn.view=11..12}] mtn.view 0
scoreboard players set @a[scores={mtn.open=11..12}] mtn.open 0
scoreboard players set #market_tick mtn.sys 0
data modify storage mtnpc:templates entries set value {}
