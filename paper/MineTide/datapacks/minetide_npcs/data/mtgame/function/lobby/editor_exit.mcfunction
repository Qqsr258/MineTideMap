execute if score #active mt.maps matches 3 run return run function mtgame:maps/fungus/lobby/editor_exit
execute unless entity @s[tag=mtg.member,tag=mtg.was_creative] run return 0
scoreboard players set @s mt.edit 1
