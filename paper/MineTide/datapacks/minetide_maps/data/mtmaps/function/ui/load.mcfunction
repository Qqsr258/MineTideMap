scoreboard objectives add mt.maps dummy
scoreboard objectives add mt.map trigger
execute unless score #choice mt.maps matches 1..7 run scoreboard players set #choice mt.maps 1
execute unless score #active mt.maps matches 1..6 run scoreboard players set #active mt.maps 1
scoreboard players set #paint mt.maps 0
scoreboard players set #pulse mt.maps 20
data modify storage mtmaps:wall catalog set value [{"route":"classic","choice":1,"label":"minetide.mapmenu.classic","fallback":"经典矿井"},{"route":"shaft","choice":2,"label":"minetide.mapmenu.shaft","fallback":"冰冻矿井"},{"route":"fungus","choice":4,"label":"minetide.mapmenu.fungus","fallback":"巨蕈深窟"},{"route":"reactor","choice":5,"label":"minetide.mapmenu.reactor","fallback":"熔核深井"},{"route":"cryolab","choice":6,"label":"minetide.mapmenu.cryolab","fallback":"超导磁浮所"},{"route":"collider","choice":7,"label":"minetide.mapmenu.collider","fallback":"量子对撞环"}]
scoreboard players set #wallpage mt.maps 0
scoreboard players set #four mt.maps 4
