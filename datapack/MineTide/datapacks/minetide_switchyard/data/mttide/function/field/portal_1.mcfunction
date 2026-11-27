scoreboard players set #dest mt.field 174
scoreboard players set #gx mt.field 10
scoreboard players set #gy mt.field 78
scoreboard players set #gz mt.field 47
data modify storage mttide:field_work goalpos set value [10.5d,78d,47.5d]
execute positioned 10.5 78 47.5 if entity @s[distance=..0.60] run scoreboard players set #near mt.field 1
