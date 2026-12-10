execute if score #e1 mt.gate matches 0 run data modify storage mtgate:status e1 set value '{"text":"E1 ✕","color":"gray"}'
execute if score #e1 mt.gate matches 1 run data modify storage mtgate:status e1 set value '{"text":"E1 ✔","color":"green"}'
execute if score #e2 mt.gate matches 0 run data modify storage mtgate:status e2 set value '{"text":"E2 ✕","color":"gray"}'
execute if score #e2 mt.gate matches 1 run data modify storage mtgate:status e2 set value '{"text":"E2 ✔","color":"green"}'
execute if score #e3 mt.gate matches 0 run data modify storage mtgate:status e3 set value '{"text":"E3 ✕","color":"gray"}'
execute if score #e3 mt.gate matches 1 run data modify storage mtgate:status e3 set value '{"text":"E3 ✔","color":"green"}'
execute if score #e4 mt.gate matches 0 run data modify storage mtgate:status e4 set value '{"text":"E4 ✕","color":"gray"}'
execute if score #e4 mt.gate matches 1 run data modify storage mtgate:status e4 set value '{"text":"E4 ✔","color":"green"}'
tellraw @s ["",{"nbt":"e1","storage":"mtgate:status","interpret":true},"   ",{"nbt":"e2","storage":"mtgate:status","interpret":true},"   ",{"nbt":"e3","storage":"mtgate:status","interpret":true},"   ",{"nbt":"e4","storage":"mtgate:status","interpret":true}]
