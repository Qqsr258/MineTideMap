scoreboard players set @s mt.wait 0
scoreboard players add @s mt.stall 1
execute unless score #hurt mt.ai matches 4.. run function mttide:move/tick
