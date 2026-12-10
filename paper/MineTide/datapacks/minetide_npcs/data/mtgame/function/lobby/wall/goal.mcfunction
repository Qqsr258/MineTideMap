$data modify entity 1dde3173-0847-5af5-ac34-6a0f433097ff text set value "{\"translate\":\"minetide.wall.value_goal\",\"fallback\":\"%s 颗\",\"color\":\"white\",\"bold\":true,\"with\":[{\"text\":\"$(value)\"}]}"
scoreboard players operation #wall_goal mtg.match = #goal mtg.match
