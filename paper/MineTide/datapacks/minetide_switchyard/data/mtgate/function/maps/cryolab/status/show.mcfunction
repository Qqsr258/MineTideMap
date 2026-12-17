scoreboard players set @s mt.status 0
execute if score #cryolab_g0 mt.gate matches 0 run data modify storage mtgate:status g0 set value '{"text":"W1 ✕","color":"gray"}'
execute if score #cryolab_g0 mt.gate matches 1 run data modify storage mtgate:status g0 set value '{"text":"W1 ✔","color":"green"}'
execute if score #cryolab_g1 mt.gate matches 0 run data modify storage mtgate:status g1 set value '{"text":"W2 ✕","color":"gray"}'
execute if score #cryolab_g1 mt.gate matches 1 run data modify storage mtgate:status g1 set value '{"text":"W2 ✔","color":"green"}'
execute if score #cryolab_g2 mt.gate matches 0 run data modify storage mtgate:status g2 set value '{"text":"E1 ✕","color":"gray"}'
execute if score #cryolab_g2 mt.gate matches 1 run data modify storage mtgate:status g2 set value '{"text":"E1 ✔","color":"green"}'
execute if score #cryolab_g3 mt.gate matches 0 run data modify storage mtgate:status g3 set value '{"text":"E2 ✕","color":"gray"}'
execute if score #cryolab_g3 mt.gate matches 1 run data modify storage mtgate:status g3 set value '{"text":"E2 ✔","color":"green"}'
tellraw @s ["", {"nbt": "g0", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g1", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g2", "storage": "mtgate:status", "interpret": true}, "   ", {"nbt": "g3", "storage": "mtgate:status", "interpret": true}]
