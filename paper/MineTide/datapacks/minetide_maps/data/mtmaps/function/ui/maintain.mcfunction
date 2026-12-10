scoreboard players set #pulse mt.maps 0
scoreboard players enable @a mt.map
execute unless score #paint mt.maps = #choice mt.maps run function mtmaps:ui/paint
