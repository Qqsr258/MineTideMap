scoreboard players set #dest mt.field 362
scoreboard players set #gx mt.field 81
scoreboard players set #gy mt.field 78
scoreboard players set #gz mt.field 118
data modify storage mttide:field_work goalpos set value [81.5d,78d,118.5d]
execute positioned 81.5 78 118.5 if entity @s[distance=..0.60] run scoreboard players set #near mt.field 1
