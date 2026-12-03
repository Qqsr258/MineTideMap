execute if score @s mtn.recall matches 1.. run return run tag @s remove mtn.item_hud
execute if score @s mtg.work matches 1.. run return run tag @s remove mtn.item_hud
execute if score @s mtr.hand matches 1.. run return run tag @s remove mtn.item_hud
tag @s remove mtn.item_hud
execute unless function mtnpc:recall/eligible run return run title @s actionbar {"text":""}
tag @s add mtg.redraw_weight
function mtgame:burden/weigh
