execute unless score #watch_fx mtn.sys matches 1..4 run particle minecraft:angry_villager ~ ~2.8 ~ 0.52 0.38 0.52 0 3 normal
scoreboard players add #watch_fx mtn.sys 1
execute if score #watch_fx mtn.sys matches 5.. run scoreboard players set #watch_fx mtn.sys 0
