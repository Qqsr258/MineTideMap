execute if score @s mt.squad matches 1.. run return 0
scoreboard players add #issued mt.squad 0
scoreboard players operation @s mt.squad = #issued mt.squad
scoreboard players operation @s mt.squad /= #three mt.squad
scoreboard players add @s mt.squad 1
scoreboard players add #issued mt.squad 1
