scoreboard players set #gate_crushed mtg.sys 0
scoreboard players set #gate_killed mtg.sys 0
scoreboard players set #gate_enemy mtg.sys 0
tag @a[tag=mtj.operator] remove mtj.operator
execute if entity @s[type=player] run tag @s add mtj.operator
execute if entity @s[type=player] run function mtach:journal/gate
