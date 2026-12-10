$data modify entity cb96de6f-adb9-5bfc-a23e-b1e062f8f67f text set value "{\"translate\":\"minetide.wall.value_limit\",\"fallback\":\"%s 分钟\",\"color\":\"white\",\"bold\":true,\"with\":[{\"text\":\"$(value)\"}]}"
execute if score #limit mtg.match matches 0 run data modify entity cb96de6f-adb9-5bfc-a23e-b1e062f8f67f text set value "{\"translate\":\"minetide.wall.unlimited\",\"fallback\":\"无时限\",\"color\":\"white\",\"bold\":true}"
scoreboard players operation #wall_limit mtg.match = #limit mtg.match
