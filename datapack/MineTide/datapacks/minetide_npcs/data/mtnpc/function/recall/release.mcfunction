execute unless entity @s[tag=mtg.carrier] run function mtgame:burden/release_glow
title @s actionbar {"text":""}
execute if entity @s[tag=mtg.kitted,gamemode=!spectator] run tag @s add mtg.redraw_weight
