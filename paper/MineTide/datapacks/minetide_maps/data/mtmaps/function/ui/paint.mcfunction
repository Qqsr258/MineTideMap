execute if data storage mtmaps:wall slots.slot0 run function mtmaps:ui/grid/paint_slot0 with storage mtmaps:wall slots.slot0
execute unless data storage mtmaps:wall slots.slot0 run data modify entity 053d6fcd-967e-5d9b-a9ca-afce58018464 text set value "{\"text\":\"\",\"color\":\"white\",\"bold\":true}"
execute if data storage mtmaps:wall slots.slot1 run function mtmaps:ui/grid/paint_slot1 with storage mtmaps:wall slots.slot1
execute unless data storage mtmaps:wall slots.slot1 run data modify entity ccd9af40-98ad-5acf-aa94-a48290644e65 text set value "{\"text\":\"\",\"color\":\"white\",\"bold\":true}"
execute if data storage mtmaps:wall slots.slot2 run function mtmaps:ui/grid/paint_slot2 with storage mtmaps:wall slots.slot2
execute unless data storage mtmaps:wall slots.slot2 run data modify entity 2c38693c-ef0b-5ff4-8dfd-ea5190718ae6 text set value "{\"text\":\"\",\"color\":\"white\",\"bold\":true}"
execute if data storage mtmaps:wall slots.slot3 run function mtmaps:ui/grid/paint_slot3 with storage mtmaps:wall slots.slot3
execute unless data storage mtmaps:wall slots.slot3 run data modify entity 128603c8-30a9-5e37-b828-4a69cd2a8280 text set value "{\"text\":\"\",\"color\":\"white\",\"bold\":true}"
execute if score #choice mt.maps matches 3 run data modify entity 8aed70d7-5689-5627-8723-2c613d3fe6db text set value "{\"translate\":\"minetide.mapmenu.random\",\"fallback\":\"随机地图\",\"bold\":true,\"color\":\"green\"}"
execute unless score #choice mt.maps matches 3 run data modify entity 8aed70d7-5689-5627-8723-2c613d3fe6db text set value "{\"translate\":\"minetide.mapmenu.random\",\"fallback\":\"随机地图\",\"bold\":true,\"color\":\"white\"}"
scoreboard players operation #paint mt.maps = #choice mt.maps
