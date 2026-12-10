scoreboard players operation #damage_tier mt.chase = @s mt.tier
execute if score @s mt.tier matches 0 run data modify storage mtchase:q damage set value {amount:2}
execute if score @s mt.tier matches 1 run data modify storage mtchase:q damage set value {amount:3}
execute if score @s mt.tier matches 2 run data modify storage mtchase:q damage set value {amount:4}
execute if score @s mt.tier matches 3 run data modify storage mtchase:q damage set value {amount:6}
execute if score @s mt.tier matches 4 run data modify storage mtchase:q damage set value {amount:8}
execute if score @s mt.tier matches 5 run data modify storage mtchase:q damage set value {amount:10}
