tag @s add mtn.perk_vitality
execute store success score #has_vitality mtn.sys run attribute @s minecraft:max_health modifier value get mtnpc:team_vitality
execute unless score #has_vitality mtn.sys matches 1 run attribute @s minecraft:max_health modifier add mtnpc:team_vitality 10 add_value
