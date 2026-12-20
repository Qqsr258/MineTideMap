execute unless score @s mtach.order = #round mtg.match run return 0
scoreboard players reset @s mtach.order
execute unless function mtach:player/ensure_participant run return 0
scoreboard players add @s mtach.smith 1
tag @s add mtach.ui_smith
function mtach:journal/order
