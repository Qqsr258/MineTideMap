scoreboard players set @s mt.hwins 0
scoreboard players set @s mt.hgames 0
scoreboard players set @s mt.hkills 0
data modify storage hub:read id.a set from entity @s UUID[0]
data modify storage hub:read id.b set from entity @s UUID[1]
data modify storage hub:read id.c set from entity @s UUID[2]
data modify storage hub:read id.d set from entity @s UUID[3]
function hub:index with storage hub:read id
