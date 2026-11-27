scoreboard players operation #aimx mt.field = #nx mt.field
scoreboard players operation #aimx mt.field *= #1000 mt.field
scoreboard players add #aimx mt.field 500
scoreboard players operation #aimz mt.field = #nz mt.field
scoreboard players operation #aimz mt.field *= #1000 mt.field
scoreboard players add #aimz mt.field 500
return run function mttide:field/sweep
