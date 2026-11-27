execute on vehicle if entity @s[type=minecraft:chicken,nbt={IsChickenJockey:1b}] run function mttide:mob/remove_jockey
ride @s dismount
tp @s ~ ~ ~
scoreboard players set @s mt.stall 0
