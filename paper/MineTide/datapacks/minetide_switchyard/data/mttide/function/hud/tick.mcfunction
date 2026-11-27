execute if score #hud_on mt.wave matches 1 if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run function mttide:hud/hide
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
scoreboard players add #hud_clock mt.wave 1
execute if score #hud_clock mt.wave matches 10.. run function mttide:hud/update
