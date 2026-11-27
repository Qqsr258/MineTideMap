function mttide:mob/configure
execute unless entity @s[tag=mt_ranged] run function mttide:mob/equip
execute if entity @s[tag=mt_ranged] run function mttide:archer/equip
execute store result entity @s Health float 1 run attribute @s minecraft:max_health get
