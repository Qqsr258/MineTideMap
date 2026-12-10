execute unless score #phase mtg.match matches 1 run return 0
execute unless score #practice mtg.match matches 0 run return 0
execute unless score #roller_round mtg.sys = #round mtg.match run return 0
execute unless score #gate_crushed mtg.sys matches 1.. unless score #gate_killed mtg.sys matches 1 run return 0
scoreboard players set #gate_swoop mtg.sys 0
scoreboard players operation #roller_before mtg.sys = #roller_crushed mtg.sys
scoreboard players operation #roller_crushed mtg.sys += #gate_crushed mtg.sys
execute if score #roller_before mtg.sys matches ..2 if score #roller_crushed mtg.sys matches 3.. run scoreboard players set #gate_swoop mtg.sys 1
scoreboard players operation #gate_remote mtg.sys = #roller_remote mtg.sys
function mtach:gate/roller_award with storage mtach:gate roller
