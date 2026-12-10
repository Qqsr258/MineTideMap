execute if score #w1 mt.gate matches 0 run data modify storage mtgate:status w1 set value '{"text":"W1 ✕","color":"gray"}'
execute if score #w1 mt.gate matches 1 run data modify storage mtgate:status w1 set value '{"text":"W1 ✔","color":"green"}'
execute if score #w2 mt.gate matches 0 run data modify storage mtgate:status w2 set value '{"text":"W2 ✕","color":"gray"}'
execute if score #w2 mt.gate matches 1 run data modify storage mtgate:status w2 set value '{"text":"W2 ✔","color":"green"}'
execute if score #w3 mt.gate matches 0 run data modify storage mtgate:status w3 set value '{"text":"W3 ✕","color":"gray"}'
execute if score #w3 mt.gate matches 1 run data modify storage mtgate:status w3 set value '{"text":"W3 ✔","color":"green"}'
execute if score #w4 mt.gate matches 0 run data modify storage mtgate:status w4 set value '{"text":"W4 ✕","color":"gray"}'
execute if score #w4 mt.gate matches 1 run data modify storage mtgate:status w4 set value '{"text":"W4 ✔","color":"green"}'
tellraw @s ["",{"nbt":"w1","storage":"mtgate:status","interpret":true},"   ",{"nbt":"w2","storage":"mtgate:status","interpret":true},"   ",{"nbt":"w3","storage":"mtgate:status","interpret":true},"   ",{"nbt":"w4","storage":"mtgate:status","interpret":true}]
