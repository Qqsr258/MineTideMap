# Once per active formal round tick, before any per-player calls.
execute if score #gui mtn.sys matches 1.. run return 0
execute unless score #active mt.maps matches 2 run return 0
scoreboard players operation #button_round mta.buttons = #round mtg.match
execute in minecraft:overworld store success score #arm1 mta.buttons run execute if block 46 84 80 minecraft:polished_blackstone_button[powered=false]
execute in minecraft:overworld store success score #arm2 mta.buttons run execute if block 89 79 48 minecraft:polished_blackstone_button[powered=false]
execute in minecraft:overworld store success score #arm3 mta.buttons run execute if block 48 84 49 minecraft:polished_blackstone_button[powered=false]
execute in minecraft:overworld store success score #arm4 mta.buttons run execute if block 88 86 51 minecraft:polished_blackstone_button[powered=false]
