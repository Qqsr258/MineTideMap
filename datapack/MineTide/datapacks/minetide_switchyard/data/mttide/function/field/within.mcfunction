scoreboard players operation #ax mt.field = #tx mt.field
scoreboard players operation #ax mt.field -= #sx mt.field
scoreboard players operation #az mt.field = #tz mt.field
scoreboard players operation #az mt.field -= #sz mt.field
execute if score #ax mt.field matches ..-1 run scoreboard players operation #ax mt.field *= #neg mt.vec
execute if score #az mt.field matches ..-1 run scoreboard players operation #az mt.field *= #neg mt.vec
execute if score #ax mt.field >= #az mt.field if function mttide:field/along_x run return 1
execute if score #az mt.field matches 1.. if function mttide:field/along_z run return 1
execute if score #ax mt.field < #az mt.field if score #ax mt.field matches 1.. run return run function mttide:field/along_x
return 0
