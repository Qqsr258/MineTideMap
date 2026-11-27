data merge entity @s {IsBaby:0b,LeftHanded:0b,CanBreakDoors:0b,PersistenceRequired:1b,PortalCooldown:8000}
attribute @s minecraft:movement_speed base set 0
attribute @s minecraft:follow_range base set 0
attribute @s minecraft:attack_damage base set 0
execute if entity @s[type=minecraft:husk] run attribute @s minecraft:spawn_reinforcements base set 0
attribute @s minecraft:step_height base set 1.05
function mttide:loot/setup
tag @s add mt_fixed_runner
