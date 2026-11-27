execute if score @s mtg.hud_kg matches 0.. run title @s actionbar {"text":""}
scoreboard players reset @s mtg.hud_kg
tag @s remove mtg.redraw_weight
function mtgame:burden/clear_tier
execute if entity @s[tag=mtg.carrier] run function mtgame:burden/unmark
scoreboard players reset @s mtg.burden
scoreboard players reset @s mtg.kg
