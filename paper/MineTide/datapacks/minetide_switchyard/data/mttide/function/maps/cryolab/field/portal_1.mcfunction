scoreboard players set #dest mt.field 98
scoreboard players set #gx mt.field 63
scoreboard players set #gy mt.field 71
scoreboard players set #gz mt.field 20
data modify storage mttide:field_work goalpos set value [63.5d,71d,20.5d]
execute positioned 63.5 71 20.5 if entity @s[distance=..0.85] run scoreboard players set #near mt.field 1
