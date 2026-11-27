execute store result storage mttide:field_work q.src int 1 run scoreboard players get #src mt.field
execute store result storage mttide:field_work q.dest int 1 run scoreboard players get #dest mt.field
execute store result storage mttide:field_work q.mask int 1 run scoreboard players get #mask mt.field
function mttide:field/cached_policy with storage mttide:field_work q
