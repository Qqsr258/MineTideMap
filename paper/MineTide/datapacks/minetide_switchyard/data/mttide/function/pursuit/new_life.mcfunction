scoreboard players add #player mt.ai 1
scoreboard players operation @s mt.pid = #player mt.ai
scoreboard players set @s mt.life 0
execute if score @s mt.deaths matches 0.. run scoreboard players operation @s mt.life = @s mt.deaths
