attribute @s minecraft:max_health base set 15
attribute @s minecraft:movement_speed base set 0
attribute @s minecraft:follow_range base set 0
attribute @s minecraft:attack_damage base set 0
item replace entity @s weapon.mainhand with minecraft:stick[minecraft:item_model="minecraft:bow"]
item replace entity @s armor.head with minecraft:skeleton_skull
data merge entity @s {"Bukkit.Aware":0b}
scoreboard players set @s mt.vec 20
