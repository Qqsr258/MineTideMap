$execute store success score #struck mt.vec run damage @a[tag=mt_goal,limit=1] $(amount) minecraft:mob_attack by @s
execute if score #struck mt.vec matches 1 at @a[tag=mt_goal,limit=1] run function mtchase:did_hit
