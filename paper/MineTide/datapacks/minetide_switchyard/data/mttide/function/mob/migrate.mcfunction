function mttide:mob/wounds
execute if predicate mttide:chicken_rider run function mttide:mob/dismount
attribute @s minecraft:follow_range modifier remove minecraft:random_spawn_bonus
attribute @s minecraft:follow_range modifier remove minecraft:zombie_random_spawn_bonus
attribute @s minecraft:knockback_resistance modifier remove minecraft:random_spawn_bonus
attribute @s minecraft:max_health modifier remove minecraft:leader_zombie_bonus
attribute @s minecraft:spawn_reinforcements modifier remove minecraft:leader_zombie_bonus
attribute @s minecraft:spawn_reinforcements modifier remove minecraft:reinforcement_caller_charge
attribute @s minecraft:spawn_reinforcements modifier remove minecraft:reinforcement_callee_charge
function mttide:mob/configure
function mttide:mob/resize
