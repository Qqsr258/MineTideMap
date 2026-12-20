execute if entity @s[nbt={Health:0.0f}] run return 0
execute if score @s mt.tier matches 0 run function mttide:loot/roll_0
execute if score @s mt.tier matches 1 run function mttide:loot/roll_1
execute if score @s mt.tier matches 2 run function mttide:loot/roll_2
execute if score @s mt.tier matches 3 run function mttide:loot/roll_3
execute if score @s mt.tier matches 4 run function mttide:loot/roll_4
execute if score @s mt.tier matches 5 run function mttide:loot/roll_5
tag @s add mt.journal_crush
execute as @a[tag=mtj.operator,limit=1] run function mtach:journal/brake
tag @s remove mt.journal_crush
function mttide:mob/retire
execute if entity @s[type=#mttide:runners,tag=!mtg.guard,tag=!mtn.station,nbt={Health:0f}] run scoreboard players add #gate_crushed mtg.sys 1
