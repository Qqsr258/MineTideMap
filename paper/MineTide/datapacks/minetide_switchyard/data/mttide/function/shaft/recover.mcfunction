function mttide:field/source
execute if score #src mt.field matches ..-1 run return run function mttide:shaft/stuck
scoreboard players operation #dest mt.field = @s mt.sreg
scoreboard players set #near mt.field 0
scoreboard players set #last_player mt.field -1
scoreboard players set #tagged mt.field 0
data modify storage mttide:field_work goalpos set value [0d,0d,0d]
execute store result storage mttide:field_work goalpos[0] double 0.001 run scoreboard players get @s mt.sx
execute store result storage mttide:field_work goalpos[1] double 0.001 run scoreboard players get @s mt.sy
execute store result storage mttide:field_work goalpos[2] double 0.001 run scoreboard players get @s mt.sz
execute store result score #gx mt.field run data get storage mttide:field_work goalpos[0]
execute store result score #gy mt.field run data get storage mttide:field_work goalpos[1]
execute store result score #gz mt.field run data get storage mttide:field_work goalpos[2]
scoreboard players set #route mt.ai 0
function mttide:field/plan
execute if score #route mt.ai matches 1.. run return run scoreboard players set @s mt.sfail 0
function mttide:shaft/stuck
