scoreboard objectives add mt.maps dummy
scoreboard objectives add mt.map trigger
execute unless score #choice mt.maps matches 1..3 run scoreboard players set #choice mt.maps 1
execute unless score #active mt.maps matches 1..2 run scoreboard players set #active mt.maps 1
scoreboard players set #paint mt.maps 0
scoreboard players set #pulse mt.maps 20
data modify storage mtmaps:wall catalog set value [{"route":"classic","choice":1,"label":"minetide.mapmenu.classic","fallback":"怪潮矿井"},{"route":"shaft","choice":2,"label":"minetide.mapmenu.shaft","fallback":"双路矿井"}]
scoreboard players set #wallpage mt.maps 0
scoreboard players set #four mt.maps 4
