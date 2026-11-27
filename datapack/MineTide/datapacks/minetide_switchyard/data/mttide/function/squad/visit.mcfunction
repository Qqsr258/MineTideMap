execute if score @s mt.sframe = #epoch mt.field run return 0
execute store result storage mttide:work nav.squad int 1 run scoreboard players get @s mt.squad
execute store result storage mttide:work nav.origin int 1 run scoreboard players get @s mt.from
execute store result storage mttide:work nav.mask int 1 run scoreboard players get #mask mt.field
data modify storage mttide:field_work q.squad set from storage mttide:work nav.squad
function mttide:squad/group with storage mttide:work nav
