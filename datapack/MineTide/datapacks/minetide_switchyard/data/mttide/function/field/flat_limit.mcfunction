scoreboard players operation #ax mt.vec = #dx mt.vec
scoreboard players operation #az mt.vec = #dz mt.vec
execute if score #ax mt.vec matches ..-1 run scoreboard players operation #ax mt.vec *= #neg mt.vec
execute if score #az mt.vec matches ..-1 run scoreboard players operation #az mt.vec *= #neg mt.vec
scoreboard players operation #ax mt.vec += #az mt.vec
execute if score #ax mt.vec matches 32001.. run function mttide:field/scale_vector
execute if score #ax mt.vec > #speed mt.vec run function mttide:move/lower_length
execute if score #ax mt.vec > #speed mt.vec run function mttide:move/limit
