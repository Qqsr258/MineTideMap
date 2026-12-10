tag @s add mtg.play
scoreboard players operation @s mtg.round = #round mtg.match
execute if score #shuffle_side mtg.match matches 0 run team join mt_north @s
execute if score #shuffle_side mtg.match matches 0 run tellraw @s ["",{"translate":"minetide.shaft.variant.text.5372b2ef1209","fallback":"你已加入青队。","color":"aqua"}]
execute if score #shuffle_side mtg.match matches 1 run team join mt_east @s
execute if score #shuffle_side mtg.match matches 1 run tellraw @s ["",{"translate":"minetide.text.96ed78e49a96","fallback":"你已加入橙队。","color":"gold"}]
execute at @s run function mtgame:marker/select
scoreboard players add #shuffle_side mtg.match 1
execute if score #shuffle_side mtg.match matches 2 run scoreboard players set #shuffle_side mtg.match 0
