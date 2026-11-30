execute unless items entity @s weapon.mainhand minecraft:mace run return run scoreboard players set #modified mtn.sys 1
item modify entity @s weapon.mainhand mtnpc:forge/mace_leap
execute store success score #modified mtn.sys run function mtnpc:mace/forge
