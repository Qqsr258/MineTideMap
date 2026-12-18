scoreboard players set @s mt.status 0
execute if score #collider_g0 mt.gate matches 0 run data modify storage mtgate:status g0 set value '{"text":"Q1 ✕","color":"gray"}'
execute if score #collider_g0 mt.gate matches 1 run data modify storage mtgate:status g0 set value '{"text":"Q1 ✔","color":"green"}'
execute if score #collider_g1 mt.gate matches 0 run data modify storage mtgate:status g1 set value '{"text":"Q2 ✕","color":"gray"}'
execute if score #collider_g1 mt.gate matches 1 run data modify storage mtgate:status g1 set value '{"text":"Q2 ✔","color":"green"}'
execute if score #collider_g2 mt.gate matches 0 run data modify storage mtgate:status g2 set value '{"text":"Q4 ✕","color":"gray"}'
execute if score #collider_g2 mt.gate matches 1 run data modify storage mtgate:status g2 set value '{"text":"Q4 ✔","color":"green"}'
execute if score #collider_g3 mt.gate matches 0 run data modify storage mtgate:status g3 set value '{"text":"Q3 ✕","color":"gray"}'
execute if score #collider_g3 mt.gate matches 1 run data modify storage mtgate:status g3 set value '{"text":"Q3 ✔","color":"green"}'
tellraw @s ["", {"nbt": "g0", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g1", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g2", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g3", "storage": "mtgate:status", "interpret": true}]
