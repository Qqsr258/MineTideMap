function mttide:mob/equip
execute store result score #new_max mt.vec run attribute @s minecraft:max_health get 1000
scoreboard players operation #hp mt.vec += #new_max mt.vec
execute if score #hp mt.vec matches ..0 run scoreboard players set #hp mt.vec 1000
scoreboard players operation #hp mt.vec < #new_max mt.vec
execute store result entity @s Health float 0.001 run scoreboard players get #hp mt.vec
