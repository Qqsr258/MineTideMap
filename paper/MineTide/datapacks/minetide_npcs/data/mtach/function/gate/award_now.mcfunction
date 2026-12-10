execute if score #gate_crushed mtg.sys matches 1.. run scoreboard players operation @s mtach.swept += #gate_crushed mtg.sys
execute if score #gate_crushed mtg.sys matches 1.. run function mtach:progress/swept
execute if score #gate_swoop mtg.sys matches 1 run advancement grant @s only mtach:one_fell_swoop
execute if score #gate_killed mtg.sys matches 1 run advancement grant @s only mtach:blessing_in_disguise
execute if score #gate_remote mtg.sys matches 1 if score #gate_enemy mtg.sys matches 1 run advancement grant @s only mtach:remote_control
