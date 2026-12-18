scoreboard players set #dest mt.field 2
scoreboard players set #gx mt.field 30
scoreboard players set #gy mt.field 69
scoreboard players set #gz mt.field 63
data modify storage mttide:field_work goalpos set value [30.5d,69d,63.5d]
execute positioned 30.5 69 63.5 if entity @s[distance=..0.85] run scoreboard players set #near mt.field 1
