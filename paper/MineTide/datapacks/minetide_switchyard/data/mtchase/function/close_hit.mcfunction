$execute store success score #struck mt.vec run damage @s $(amount) minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score #struck mt.vec matches 1 at @s run function mtchase:did_hit
