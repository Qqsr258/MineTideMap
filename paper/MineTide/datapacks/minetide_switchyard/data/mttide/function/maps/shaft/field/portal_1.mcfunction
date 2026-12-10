scoreboard players set #dest mt.field 24
scoreboard players set #gx mt.field 65
scoreboard players set #gy mt.field 78
scoreboard players set #gz mt.field 60
data modify storage mttide:field_work goalpos set value [65.5d,78d,60.5d]
execute positioned 65.5 78 60.5 if entity @s[distance=..0.60] run scoreboard players set #near mt.field 1
