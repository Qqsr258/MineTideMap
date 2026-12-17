scoreboard players set #dest mt.field 205
scoreboard players set #gx mt.field 97
scoreboard players set #gy mt.field 69
scoreboard players set #gz mt.field 30
data modify storage mttide:field_work goalpos set value [97.5d,69d,30.5d]
execute positioned 97.5 69 30.5 if entity @s[distance=..0.85] run scoreboard players set #near mt.field 1
