scoreboard players set #dest mt.field 106
scoreboard players set #gx mt.field 64
scoreboard players set #gy mt.field 71
scoreboard players set #gz mt.field 107
data modify storage mttide:field_work goalpos set value [64.5d,71d,107.5d]
execute positioned 64.5 71 107.5 if entity @s[distance=..0.85] run scoreboard players set #near mt.field 1
