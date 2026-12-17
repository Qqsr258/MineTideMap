scoreboard objectives add mt.maps dummy
scoreboard objectives add mt.map trigger
execute unless score #choice mt.maps matches 1..4 run scoreboard players set #choice mt.maps 1
execute unless score #active mt.maps matches 1..3 run scoreboard players set #active mt.maps 1
scoreboard players set #paint mt.maps 0
scoreboard players set #pulse mt.maps 20
data modify storage mtmaps:wall catalog set value [{"route":"classic","choice":1,"label":"minetide.mapmenu.classic","fallback":"经典矿井"},{"route":"shaft","choice":2,"label":"minetide.mapmenu.shaft","fallback":"冰冻矿井"},{"route":"fungus","choice":4,"label":"minetide.mapmenu.fungus","fallback":"巨蕈深窟"}]
scoreboard players set #wallpage mt.maps 0
scoreboard players set #four mt.maps 4
