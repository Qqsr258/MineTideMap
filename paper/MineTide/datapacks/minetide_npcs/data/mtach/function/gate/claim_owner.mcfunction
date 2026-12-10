$execute unless data storage mtach:gate pending[{owner:$(owner)}] run return 0
$execute unless data storage mtach:gate pending[{owner:$(owner)}].swept run advancement grant @s only mtach:one_fell_swoop
$execute if data storage mtach:gate pending[{owner:$(owner)}].swoop run advancement grant @s only mtach:one_fell_swoop
$execute if data storage mtach:gate pending[{owner:$(owner)}].blessing run advancement grant @s only mtach:blessing_in_disguise
$execute if data storage mtach:gate pending[{owner:$(owner)}].remote run advancement grant @s only mtach:remote_control
$execute store result score #swept_pending mtg.sys run data get storage mtach:gate pending[{owner:$(owner)}].swept
execute if score #swept_pending mtg.sys matches 1.. run scoreboard players operation @s mtach.swept += #swept_pending mtg.sys
execute if score #swept_pending mtg.sys matches 1.. run function mtach:progress/swept
$data remove storage mtach:gate pending[{owner:$(owner)}]
