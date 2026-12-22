scoreboard players set #phase mtg.match 3
scoreboard players set #departed mtg.match 0
scoreboard players set #clean mt.edit 0
scoreboard players set #part mtg.match 0
execute if score #op mtg.match matches 2 run function mttide:admin/reset
