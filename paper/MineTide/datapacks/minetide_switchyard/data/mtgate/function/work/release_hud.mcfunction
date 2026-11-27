execute if score @s mtn.recall matches 1.. run return 0
execute if entity @s[tag=mtg.kitted,gamemode=!spectator] run return run tag @s add mtg.redraw_weight
title @s actionbar {"text":""}
