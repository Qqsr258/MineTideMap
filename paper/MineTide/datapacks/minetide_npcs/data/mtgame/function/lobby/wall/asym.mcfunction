execute if score #asym mtg.match matches 0 run data modify entity 74e4c775-2e0c-509a-96d7-e245f9bbbaf0 text set value "{\"translate\":\"minetide.wall.asym_0\",\"fallback\":\"无\",\"color\":\"green\",\"bold\":true}"
execute unless score #asym mtg.match matches 0 run data modify entity 74e4c775-2e0c-509a-96d7-e245f9bbbaf0 text set value "{\"translate\":\"minetide.wall.asym_0\",\"fallback\":\"无\",\"color\":\"white\",\"bold\":true}"
execute if score #asym mtg.match matches 1 run data modify entity 4b8d8033-b8ed-5c89-b727-67c5644bf8f5 text set value "{\"translate\":\"minetide.wall.asym_1\",\"fallback\":\"强化青队\",\"color\":\"green\",\"bold\":true}"
execute unless score #asym mtg.match matches 1 run data modify entity 4b8d8033-b8ed-5c89-b727-67c5644bf8f5 text set value "{\"translate\":\"minetide.wall.asym_1\",\"fallback\":\"强化青队\",\"color\":\"white\",\"bold\":true}"
execute if score #asym mtg.match matches 2 run data modify entity ae101ab6-0715-554c-bbe8-1dd389a411d1 text set value "{\"translate\":\"minetide.wall.asym_2\",\"fallback\":\"强化橙队\",\"color\":\"green\",\"bold\":true}"
execute unless score #asym mtg.match matches 2 run data modify entity ae101ab6-0715-554c-bbe8-1dd389a411d1 text set value "{\"translate\":\"minetide.wall.asym_2\",\"fallback\":\"强化橙队\",\"color\":\"white\",\"bold\":true}"
scoreboard players operation #wall_asym mtg.match = #asym mtg.match
