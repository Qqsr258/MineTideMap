scoreboard players operation #bow_x mt.vec *= #bow_v mt.vec
scoreboard players operation #bow_x mt.vec /= #bow_len mt.vec
execute store result score #bow_roll mt.vec run random value 0..165
execute store result score #bow_tmp mt.vec run random value 0..165
scoreboard players operation #bow_x mt.vec += #bow_roll mt.vec
scoreboard players operation #bow_x mt.vec -= #bow_tmp mt.vec
scoreboard players operation #bow_y mt.vec *= #bow_v mt.vec
scoreboard players operation #bow_y mt.vec /= #bow_len mt.vec
execute store result score #bow_roll mt.vec run random value 0..165
execute store result score #bow_tmp mt.vec run random value 0..165
scoreboard players operation #bow_y mt.vec += #bow_roll mt.vec
scoreboard players operation #bow_y mt.vec -= #bow_tmp mt.vec
scoreboard players operation #bow_z mt.vec *= #bow_v mt.vec
scoreboard players operation #bow_z mt.vec /= #bow_len mt.vec
execute store result score #bow_roll mt.vec run random value 0..165
execute store result score #bow_tmp mt.vec run random value 0..165
scoreboard players operation #bow_z mt.vec += #bow_roll mt.vec
scoreboard players operation #bow_z mt.vec -= #bow_tmp mt.vec
