scoreboard players set #stored mtn.sys 0
$execute if data storage mtnpc:orders entries.p$(id) run return 0
$execute store success score #stored mtn.sys run data modify storage mtnpc:orders entries.p$(id) set from entity @s SelectedItem
$execute if score #stored mtn.sys matches 1 if score #forge_count mtn.sys matches 2.. run data modify storage mtnpc:orders entries.p$(id).count set value 1
