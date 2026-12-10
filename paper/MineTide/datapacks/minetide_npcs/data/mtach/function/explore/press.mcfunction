# Only the Paper button activation listener supplies button numbers.
execute unless score #active mt.maps matches 2 run return 0
execute unless function mtach:player/ensure_round run return 0
execute unless entity @s[gamemode=!spectator,tag=!mtg.down,scores={mtg.deaths=0},advancements={mtach:button_hunter=false}] run return 0
$execute if entity @s[tag=mta.button$(button)] run return 0
$tag @s add mta.button$(button)
scoreboard players add @s mta.buttons 1
execute if score @s mta.buttons matches 4 run advancement grant @s only mtach:button_hunter
