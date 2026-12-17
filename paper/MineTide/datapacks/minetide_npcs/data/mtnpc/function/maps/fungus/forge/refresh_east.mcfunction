execute if score @s mtn.time matches ..0 unless dimension minecraft:overworld run return 0
execute if score @s mtn.time matches ..0 positioned 111.5 77 140.5 unless entity @s[distance=..6] run return 0
scoreboard players set #present mtn.sys 1
scoreboard players operation #east_left mtn.sys = @s mtn.time
scoreboard players operation #east_rate mtn.sys = @s mtn.rate
execute if score @s mtn.time matches -1 run scoreboard players set #east_state mtn.sys 1
execute if score @s mtn.time matches 1.. run scoreboard players set #east_state mtn.sys 2
execute if score @s mtn.time matches 0 run scoreboard players set #east_state mtn.sys 3
