scoreboard players set @s mt.status 0
execute if score #reactor_g0 mt.gate matches 0 run data modify storage mtgate:status g0 set value '{"text":"NA ✕","color":"gray"}'
execute if score #reactor_g0 mt.gate matches 1 run data modify storage mtgate:status g0 set value '{"text":"NA ✔","color":"green"}'
execute if score #reactor_g1 mt.gate matches 0 run data modify storage mtgate:status g1 set value '{"text":"NB ✕","color":"gray"}'
execute if score #reactor_g1 mt.gate matches 1 run data modify storage mtgate:status g1 set value '{"text":"NB ✔","color":"green"}'
execute if score #reactor_g2 mt.gate matches 0 run data modify storage mtgate:status g2 set value '{"text":"EA ✕","color":"gray"}'
execute if score #reactor_g2 mt.gate matches 1 run data modify storage mtgate:status g2 set value '{"text":"EA ✔","color":"green"}'
execute if score #reactor_g3 mt.gate matches 0 run data modify storage mtgate:status g3 set value '{"text":"EB ✕","color":"gray"}'
execute if score #reactor_g3 mt.gate matches 1 run data modify storage mtgate:status g3 set value '{"text":"EB ✔","color":"green"}'
execute if score #reactor_g4 mt.gate matches 0 run data modify storage mtgate:status g4 set value '{"text":"TN ✕","color":"gray"}'
execute if score #reactor_g4 mt.gate matches 1 run data modify storage mtgate:status g4 set value '{"text":"TN ✔","color":"green"}'
execute if score #reactor_g5 mt.gate matches 0 run data modify storage mtgate:status g5 set value '{"text":"TS ✕","color":"gray"}'
execute if score #reactor_g5 mt.gate matches 1 run data modify storage mtgate:status g5 set value '{"text":"TS ✔","color":"green"}'
tellraw @s ["", {"nbt": "g0", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g1", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g2", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g3", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g4", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g5", "storage": "mtgate:status", "interpret": true}]
