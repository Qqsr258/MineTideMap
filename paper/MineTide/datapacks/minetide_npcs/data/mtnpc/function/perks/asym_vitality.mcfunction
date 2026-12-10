execute store success score #has_asym_hp mtn.sys run attribute @s minecraft:max_health modifier value get mtgame:asym_vitality
execute unless score #has_asym_hp mtn.sys matches 1 run attribute @s minecraft:max_health modifier add mtgame:asym_vitality 10 add_value
