execute if entity @s[nbt={Health:0f}] run return 0
scoreboard players set #enemy_target mtg.sys 0
execute if score #gate_side mtg.sys matches 1 if entity @s[team=mt_east,tag=mtg.play] run scoreboard players set #enemy_target mtg.sys 1
execute if score #gate_side mtg.sys matches 2 if entity @s[team=mt_north,tag=mtg.play] run scoreboard players set #enemy_target mtg.sys 1
kill @s
execute unless entity @s[nbt={Health:0f}] run return 0
function mtach:journal/crushed
scoreboard players set #gate_killed mtg.sys 1
execute if score #enemy_target mtg.sys matches 1 run scoreboard players set #gate_enemy mtg.sys 1
