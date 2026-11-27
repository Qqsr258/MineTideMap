execute if score #choice mt.field matches -1 run return 0
execute if score #choice mt.field matches -2 if score #near mt.field matches 1 run return run function mttide:field/arrived
scoreboard players operation #ny mt.field = #sy mt.field
scoreboard players operation #tx mt.field = #gx mt.field
scoreboard players operation #tz mt.field = #gz mt.field
scoreboard players set #portal mt.field 0
scoreboard players set #smooth_denied mt.field 0
execute if score #choice mt.field matches 0.. run function mttide:field/border
execute if score #flat mt.field matches 1 if function mttide:field/straight run return 1
execute if score #smooth_denied mt.field matches 1 run return 0
execute if function mttide:field/grid_step run return run scoreboard players get #route mt.ai
execute if score #flat mt.field matches 1 if score #grounded mt.field matches -1..3 unless score @s mt.falign matches 1.. run return run function mttide:field/recenter
return 0
