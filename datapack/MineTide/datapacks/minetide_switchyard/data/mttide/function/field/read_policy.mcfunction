scoreboard players operation #page mt.field = #dest mt.field
scoreboard players operation #page mt.field /= #16 mt.field
scoreboard players operation #slot mt.field = #dest mt.field
scoreboard players operation #slot mt.field %= #16 mt.field
execute store result storage mttide:field_work q.src int 1 run scoreboard players get #src mt.field
execute store result storage mttide:field_work q.mask int 1 run scoreboard players get #mask mt.field
execute store result storage mttide:field_work q.page int 1 run scoreboard players get #page mt.field
execute store result storage mttide:field_work q.slot int 1 run scoreboard players get #slot mt.field
function mttide:field/lookup with storage mttide:field_work q
scoreboard players operation #group mt.field = #pool mt.field
scoreboard players operation #group mt.field /= #64 mt.field
execute store result storage mttide:field_work q.pool int 1 run scoreboard players get #pool mt.field
execute store result storage mttide:field_work q.group int 1 run scoreboard players get #group mt.field
function mttide:field/choice with storage mttide:field_work q
