scoreboard players set #gate_owned mtg.sys 0
scoreboard players set #gate_side mtg.sys 0
execute unless function mtach:player/ensure_round run return 0
scoreboard players set #gate_owned mtg.sys 1
execute if entity @s[team=mt_north] run scoreboard players set #gate_side mtg.sys 1
execute if entity @s[team=mt_east] run scoreboard players set #gate_side mtg.sys 2
