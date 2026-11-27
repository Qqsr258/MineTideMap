$execute if score @s mt.fd$(dir) matches 20.. run return run function mttide:field/denied_$(dir)
$execute unless score @s mt.fbeat = #clock mtg.sys run scoreboard players add @s mt.fd$(dir) 1
scoreboard players operation @s mt.fbeat = #clock mtg.sys
return 1
