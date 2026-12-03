execute if score @s mtn.recall matches 1.. run return 0
execute if score @s mtg.work matches 1.. run return 0
execute if score @s mtr.hand matches 1.. run return 0
execute if score @s mtn.bl_due matches 0.. run return 0
execute if score @s mtn.ref_end matches 0.. run return 0
execute if entity @s[tag=mtg.redraw_weight] run return run function mtgame:burden/show
execute unless score @s mtg.hud_kg = @s mtg.kg run return run function mtgame:burden/show
execute if score #refresh mtg.kg matches 0 run function mtgame:burden/show
