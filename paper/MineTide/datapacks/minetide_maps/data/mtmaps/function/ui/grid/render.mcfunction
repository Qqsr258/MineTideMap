execute store result score #lastpage mt.maps run data get storage mtmaps:wall catalog
scoreboard players remove #lastpage mt.maps 1
execute if score #lastpage mt.maps matches ..-1 run scoreboard players set #lastpage mt.maps 0
scoreboard players operation #lastpage mt.maps /= #four mt.maps
scoreboard players operation #wallpage mt.maps < #lastpage mt.maps
execute unless score #wallpage mt.maps matches 0.. run scoreboard players set #wallpage mt.maps 0
scoreboard players operation #entry mt.maps = #wallpage mt.maps
scoreboard players operation #entry mt.maps *= #four mt.maps
execute store result storage mtmaps:wall indices.i0 int 1 run scoreboard players get #entry mt.maps
scoreboard players add #entry mt.maps 1
execute store result storage mtmaps:wall indices.i1 int 1 run scoreboard players get #entry mt.maps
scoreboard players add #entry mt.maps 1
execute store result storage mtmaps:wall indices.i2 int 1 run scoreboard players get #entry mt.maps
scoreboard players add #entry mt.maps 1
execute store result storage mtmaps:wall indices.i3 int 1 run scoreboard players get #entry mt.maps
function mtmaps:ui/grid/fetch with storage mtmaps:wall indices
function mtmaps:ui/paint
