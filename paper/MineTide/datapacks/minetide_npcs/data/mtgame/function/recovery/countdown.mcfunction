tag @s add mtg.redraw_weight
scoreboard players operation @s mtg.hud_kg = @s mtg.kg
execute if score @s mtg.away matches 1..19 run return run title @s actionbar [{"translate":"minetide.text.6ab5c589eeed","fallback":"敌方基地 · 距离失明 ","color":"red"},{"text":"4","color":"yellow"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒","color":"red"}]
execute if score @s mtg.away matches 20..39 run return run title @s actionbar [{"translate":"minetide.text.6ab5c589eeed","fallback":"敌方基地 · 距离失明 ","color":"red"},{"text":"3","color":"yellow"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒","color":"red"}]
execute if score @s mtg.away matches 40..59 run return run title @s actionbar [{"translate":"minetide.text.6ab5c589eeed","fallback":"敌方基地 · 距离失明 ","color":"red"},{"text":"2","color":"yellow"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒","color":"red"}]
execute if score @s mtg.away matches 60..79 run return run title @s actionbar [{"translate":"minetide.text.6ab5c589eeed","fallback":"敌方基地 · 距离失明 ","color":"red"},{"text":"1","color":"yellow"},{"translate":"minetide.text.d9ad5055c354","fallback":" 秒","color":"red"}]
