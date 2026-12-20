scoreboard players set #gate_swoop mtg.sys 0
execute if score #gate_crushed mtg.sys matches 3.. run scoreboard players set #gate_swoop mtg.sys 1
scoreboard players set #gate_remote mtg.sys 0
execute if score #wind_far mtg.sys matches 1 run scoreboard players set #gate_remote mtg.sys 1
function mtach:gate/award_now
function mtach:journal/closed
tag @s remove mtj.operator
