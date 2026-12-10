tag @e[tag=mt.waypoint] remove mt.waypoint
execute unless score #w1 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=1}] at @s run function mttide:shaft/rejoin
execute unless score #e1 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=2}] at @s run function mttide:shaft/rejoin
execute unless score #w2 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=3}] at @s run function mttide:shaft/rejoin
execute unless score #e2 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=4}] at @s run function mttide:shaft/rejoin
execute unless score #w3 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=5}] at @s run function mttide:shaft/rejoin
execute unless score #e3 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=6}] at @s run function mttide:shaft/rejoin
execute unless score #w4 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=7}] at @s run function mttide:shaft/rejoin
execute unless score #e4 mt.gate matches 1 as @e[tag=mt.walk,scores={mt.dgate=8}] at @s run function mttide:shaft/rejoin
scoreboard players operation #epoch mt.dgate = #gate_epoch mt.gate
