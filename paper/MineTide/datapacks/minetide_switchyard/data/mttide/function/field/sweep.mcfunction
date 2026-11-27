execute store result score #feetx mt.field run data get storage mttide:field_work sourcepos[0] 1000
scoreboard players operation #dx mt.vec = #aimx mt.field
scoreboard players operation #dx mt.vec -= #feetx mt.field
execute store result score #feetz mt.field run data get storage mttide:field_work sourcepos[2] 1000
scoreboard players operation #dz mt.vec = #aimz mt.field
scoreboard players operation #dz mt.vec -= #feetz mt.field
function mttide:field/flat_limit
execute if score #speed mt.vec matches ..185 if score #grounded mt.field matches 0..3 if function mttide:field/open_floor run return 1
execute store result score #feetx mt.field run data get storage mttide:field_work sourcepos[0] 1000000
scoreboard players operation #nextx mt.field = #dx mt.vec
scoreboard players operation #nextx mt.field *= #1000 mt.field
scoreboard players operation #nextx mt.field += #feetx mt.field
scoreboard players operation #xlo mt.field = #feetx mt.field
scoreboard players operation #xlo mt.field < #nextx mt.field
scoreboard players operation #xhi mt.field = #feetx mt.field
scoreboard players operation #xhi mt.field > #nextx mt.field
scoreboard players remove #xlo mt.field 299999
scoreboard players add #xhi mt.field 299999
scoreboard players operation #xlo mt.field /= #1000000 mt.field
scoreboard players operation #xhi mt.field /= #1000000 mt.field
execute store result storage mttide:field_work way.xlo int 1 run scoreboard players get #xlo mt.field
execute store result storage mttide:field_work way.xhi int 1 run scoreboard players get #xhi mt.field
execute store result score #feetz mt.field run data get storage mttide:field_work sourcepos[2] 1000000
scoreboard players operation #nextz mt.field = #dz mt.vec
scoreboard players operation #nextz mt.field *= #1000 mt.field
scoreboard players operation #nextz mt.field += #feetz mt.field
scoreboard players operation #zlo mt.field = #feetz mt.field
scoreboard players operation #zlo mt.field < #nextz mt.field
scoreboard players operation #zhi mt.field = #feetz mt.field
scoreboard players operation #zhi mt.field > #nextz mt.field
scoreboard players remove #zlo mt.field 299999
scoreboard players add #zhi mt.field 299999
scoreboard players operation #zlo mt.field /= #1000000 mt.field
scoreboard players operation #zhi mt.field /= #1000000 mt.field
execute store result storage mttide:field_work way.zlo int 1 run scoreboard players get #zlo mt.field
execute store result storage mttide:field_work way.zhi int 1 run scoreboard players get #zhi mt.field
return run function mttide:field/footprint with storage mttide:field_work way
