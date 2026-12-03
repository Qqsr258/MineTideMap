execute unless entity @s[tag=mtg.kitted] run return 0
execute store result storage mtnpc:crossbow args.id int 1 run scoreboard players get @s mtn.id
function mtnpc:forge/convert_order with storage mtnpc:crossbow args
