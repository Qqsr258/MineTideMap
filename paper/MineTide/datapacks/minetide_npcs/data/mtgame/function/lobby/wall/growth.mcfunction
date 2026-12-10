$data modify entity 7a28969f-ee26-5492-b39a-a86cc636211c text set value "{\"translate\":\"minetide.wall.value_growth\",\"fallback\":\"%s 分钟\",\"color\":\"white\",\"bold\":true,\"with\":[{\"text\":\"$(value)\"}]}"
scoreboard players operation #wall_growth mtg.match = #growth mtg.match
