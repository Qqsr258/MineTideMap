tag @s add mt_bow_fired
execute store result score #bow_diff mt.vec run difficulty
data modify storage mttide:bow src set from entity @e[type=minecraft:marker,tag=mt_bow_eye,distance=..16,limit=1] Pos
data modify storage mttide:bow dst set from entity @a[tag=mt_bow_target,distance=..12,limit=1] Pos
data modify storage mttide:bow owner set from entity @s UUID
execute store result score #bow_x mt.vec run data get storage mttide:bow dst[0] 1000
execute store result score #bow_src mt.vec run data get storage mttide:bow src[0] 1000
scoreboard players operation #bow_x mt.vec -= #bow_src mt.vec
execute store result score #bow_y mt.vec run data get storage mttide:bow dst[1] 1000
execute store result score #bow_src mt.vec run data get storage mttide:bow src[1] 1000
scoreboard players operation #bow_y mt.vec -= #bow_src mt.vec
execute store result score #bow_z mt.vec run data get storage mttide:bow dst[2] 1000
execute store result score #bow_src mt.vec run data get storage mttide:bow src[2] 1000
scoreboard players operation #bow_z mt.vec -= #bow_src mt.vec
scoreboard players set #bow_two mt.vec 2
scoreboard players set #bow_five mt.vec 5
scoreboard players set #bow_v mt.vec 1600
scoreboard players operation #bow_sq mt.vec = #bow_x mt.vec
scoreboard players operation #bow_sq mt.vec *= #bow_x mt.vec
scoreboard players operation #bow_tmp mt.vec = #bow_z mt.vec
scoreboard players operation #bow_tmp mt.vec *= #bow_z mt.vec
scoreboard players operation #bow_sq mt.vec += #bow_tmp mt.vec
function mttide:archer/length
scoreboard players operation #bow_len mt.vec /= #bow_five mt.vec
scoreboard players operation #bow_y mt.vec += #bow_len mt.vec
execute as @a[tag=mt_bow_target,distance=..12,limit=1] at @s anchored eyes positioned ^ ^ ^ summon minecraft:marker run tag @s add mt_bow_pose
execute store result score #bow_pose mt.vec run data get entity @e[type=marker,tag=mt_bow_pose,distance=..16,limit=1] Pos[1] 1000
kill @e[type=marker,tag=mt_bow_pose,distance=..16,limit=1]
execute store result score #bow_src mt.vec run data get storage mttide:bow dst[1] 1000
scoreboard players operation #bow_pose mt.vec -= #bow_src mt.vec
scoreboard players set #bow_height mt.vec 700
execute if score #bow_pose mt.vec matches ..1400 run scoreboard players set #bow_height mt.vec 600
execute if score #bow_pose mt.vec matches ..500 run scoreboard players set #bow_height mt.vec 300
scoreboard players operation #bow_y mt.vec += #bow_height mt.vec
scoreboard players operation #bow_tmp mt.vec = #bow_y mt.vec
scoreboard players operation #bow_tmp mt.vec *= #bow_y mt.vec
scoreboard players operation #bow_sq mt.vec += #bow_tmp mt.vec
function mttide:archer/length
execute if score #bow_diff mt.vec matches 0 run function mttide:archer/spread_0
execute if score #bow_diff mt.vec matches 1 run function mttide:archer/spread_1
execute if score #bow_diff mt.vec matches 2 run function mttide:archer/spread_2
execute if score #bow_diff mt.vec matches 3 run function mttide:archer/spread_3
execute store result score #bow_roll mt.vec run random value 0..57425
execute store result score #bow_tmp mt.vec run random value 0..57425
scoreboard players operation #bow_roll mt.vec -= #bow_tmp mt.vec
scoreboard players set #bow_damage mt.vec 11000
scoreboard players operation #bow_damage mt.vec *= #bow_diff mt.vec
scoreboard players add #bow_damage mt.vec 200000
scoreboard players operation #bow_damage mt.vec += #bow_roll mt.vec
execute anchored eyes positioned ^ ^ ^ positioned ~ ~-0.1 ~ summon minecraft:arrow run function mttide:archer/launch
playsound minecraft:entity.skeleton.shoot hostile @a[distance=..32] ~ ~ ~ 1 1
