$execute store success score #struck mt.vec run damage @s $(amount) minecraft:mob_attack by @e[type=minecraft:husk,tag=mt_tide,tag=mt_biting,distance=..5,limit=1]
execute if score #struck mt.vec matches 1 run scoreboard players add #hits mt.wave 1
execute if score #struck mt.vec matches 1 run playsound minecraft:entity.player.attack.strong hostile @a[distance=..12] ~ ~ ~ 0.45 0.75
