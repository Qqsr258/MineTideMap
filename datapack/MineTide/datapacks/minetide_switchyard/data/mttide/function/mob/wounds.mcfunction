execute store result score #hp mt.vec run data get entity @s Health 1000
execute store result score #old_max mt.vec run attribute @s minecraft:max_health get 1000
scoreboard players operation #hp mt.vec -= #old_max mt.vec
