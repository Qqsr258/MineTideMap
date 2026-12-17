execute as @a[scores={mtg.work=1..}] at @s run function mtgate:work/tick
scoreboard players add #clock mtg.sys 1
scoreboard players add #pulse mtg.sys 1
execute if score #pulse mtg.sys matches 20.. run function mtgate:service
scoreboard players remove @a[scores={mtg.cool=1..}] mtg.cool 1
execute if score #pn mtg.cool matches 1.. run scoreboard players remove #pn mtg.cool 1
