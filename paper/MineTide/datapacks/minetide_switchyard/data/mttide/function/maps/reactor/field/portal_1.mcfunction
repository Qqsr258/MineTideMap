scoreboard players set #dest mt.field 6
scoreboard players set #gx mt.field 31
scoreboard players set #gy mt.field 69
scoreboard players set #gz mt.field 96
data modify storage mttide:field_work goalpos set value [31.5d,69d,96.5d]
execute positioned 31.5 69 96.5 if entity @s[distance=..0.85] run scoreboard players set #near mt.field 1
