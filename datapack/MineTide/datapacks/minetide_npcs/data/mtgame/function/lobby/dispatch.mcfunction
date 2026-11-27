scoreboard players operation @s mtg.action = @s mt.menu
scoreboard players set @s mt.menu 0
execute if score @s mtg.action matches 1 run return run function mtgame:lobby/menu
execute if score @s mtg.action matches 2 run return run function mtgame:lobby/enroll
execute if score @s mtg.action matches 3 run return run function mtgame:lobby/team/north
execute if score @s mtg.action matches 4 run return run function mtgame:lobby/team/east
execute if score @s mtg.action matches 5 run return run function mtgame:lobby/auto
execute if score @s mtg.action matches 6 run return run function mtgame:lobby/watch
execute if score @s mtg.action matches 7 run return run function mtgame:lobby/rules
execute if score @s mtg.action matches 8 run return run function mtgame:lobby/console
execute if score @s mtg.action matches 9 run return run function mtgame:lobby/wait
execute if score @s mtg.action matches 10 run return run function mtgame:lobby/start
execute if score @s mtg.action matches 11 run return run function mtgame:lobby/practice
execute if score @s mtg.action matches 12 run return run function mtgame:lobby/settings
execute if score @s mtg.action matches 13 run return run function mtgame:lobby/reset_prompt
execute if score @s mtg.action matches 14 run return run function mtgame:lobby/reset_confirm
execute if score @s mtg.action matches 15 run return run function mtgame:lobby/editor_exit
execute if score @s mtg.action matches 16 run return run function mtgame:lobby/shuffle
execute if score @s mtg.action matches 20 run return run function mtgame:lobby/wall/goal_remove
execute if score @s mtg.action matches 21 run return run function mtgame:lobby/wall/goal_add
execute if score @s mtg.action matches 22 run return run function mtgame:lobby/wall/limit_remove
execute if score @s mtg.action matches 23 run return run function mtgame:lobby/wall/limit_add
execute if score @s mtg.action matches 24 run return run function mtgame:lobby/wall/growth_remove
execute if score @s mtg.action matches 25 run return run function mtgame:lobby/wall/growth_add
execute if score @s mtg.action matches 26 run return run function mtgame:lobby/wall/wavegap_remove
execute if score @s mtg.action matches 27 run return run function mtgame:lobby/wall/wavegap_add
function mtgame:lobby/menu
