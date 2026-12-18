scoreboard players operation #next mt.maps = #choice mt.maps
execute if score #choice mt.maps matches 5..7 run scoreboard players remove #next mt.maps 1
execute if score #choice mt.maps matches 3 store result score #next mt.maps run random value 1..6
execute if score #choice mt.maps matches 4 run scoreboard players set #next mt.maps 3
execute if score #next mt.maps matches 1 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.classic","fallback":"经典矿井","color":"aqua"}]}
execute if score #next mt.maps matches 2 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.shaft","fallback":"冰冻矿井","color":"aqua"}]}
execute if score #next mt.maps matches 3 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.fungus","fallback":"巨蕈深窟","color":"aqua"}]}

execute if score #next mt.maps matches 4 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.reactor","fallback":"熔核深井","color":"aqua"}]}
execute if score #next mt.maps matches 5 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.cryolab","fallback":"超导磁浮所","color":"aqua"}]}
execute if score #next mt.maps matches 6 run tellraw @a[tag=mtg.member] {"translate":"minetide.mapmenu.round","fallback":"本局地图：%s","color":"gold","with":[{"translate":"minetide.mapmenu.collider","fallback":"量子对撞环","color":"aqua"}]}
