execute if score @s mtn.recall matches 1.. run return 0
execute if score @s mtg.work matches 1.. run return 0
execute if score @s mtr.hand matches 1.. run return 0
execute if score @s mtn.bl_due matches 0.. run return 0
execute if score #active mt.maps matches 3 if entity @s[tag=mtf.toxic] run return 0
execute if score @s mtg.away matches 1..79 run return run function mtgame:recovery/countdown
execute if entity @s[tag=mtg.redraw_weight] run return run function mtgame:burden/show
execute unless score @s mtg.hud_kg = @s mtg.kg run return run function mtgame:burden/show
execute if score #refresh mtg.kg matches 0 run function mtgame:burden/show
