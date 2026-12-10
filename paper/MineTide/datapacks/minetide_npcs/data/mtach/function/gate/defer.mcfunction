$execute unless data storage mtach:gate pending[{owner:$(owner)}] run data modify storage mtach:gate pending append value {owner:$(owner),swept:0}
# Older pending records only represented One Fell Swoop.
$execute unless data storage mtach:gate pending[{owner:$(owner)}].swept run data modify storage mtach:gate pending[{owner:$(owner)}].swoop set value 1b
scoreboard players set #swept_pending mtg.sys 0
$execute store result score #swept_pending mtg.sys run data get storage mtach:gate pending[{owner:$(owner)}].swept
scoreboard players operation #swept_pending mtg.sys += #gate_crushed mtg.sys
$execute store result storage mtach:gate pending[{owner:$(owner)}].swept int 1 run scoreboard players get #swept_pending mtg.sys
$execute if score #gate_swoop mtg.sys matches 1 run data modify storage mtach:gate pending[{owner:$(owner)}].swoop set value 1b
$execute if score #gate_killed mtg.sys matches 1 run data modify storage mtach:gate pending[{owner:$(owner)}].blessing set value 1b
$execute if score #gate_remote mtg.sys matches 1 if score #gate_enemy mtg.sys matches 1 run data modify storage mtach:gate pending[{owner:$(owner)}].remote set value 1b
