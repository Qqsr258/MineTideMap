data modify entity @s Owner set from storage mttide:bow owner
data merge entity @s {pickup:0b,crit:0b}
execute store result entity @s damage double 0.00001 run scoreboard players get #bow_damage mt.vec
execute store result entity @s Motion[0] double 0.001 run scoreboard players get #bow_x mt.vec
execute store result entity @s Motion[1] double 0.001 run scoreboard players get #bow_y mt.vec
execute store result entity @s Motion[2] double 0.001 run scoreboard players get #bow_z mt.vec
