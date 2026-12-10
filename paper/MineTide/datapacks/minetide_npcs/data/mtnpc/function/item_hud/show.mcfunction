execute if score @s mtn.recall matches 1.. run return run tag @s remove mtn.item_hud
execute if score @s mtg.work matches 1.. run return run tag @s remove mtn.item_hud
execute if score @s mtr.hand matches 1.. run return run tag @s remove mtn.item_hud
tag @s add mtn.item_hud
function mtnpc:item_hud/blink
