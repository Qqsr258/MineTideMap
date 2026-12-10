scoreboard players operation #next mt.maps = #choice mt.maps
execute if score #choice mt.maps matches 3 store result score #next mt.maps run random value 1..2
execute if score #next mt.maps matches 1 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.classic","fallback":"怪潮矿井","color":"aqua"}]}
execute if score #next mt.maps matches 2 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.shaft","fallback":"双路矿井","color":"aqua"}]}
