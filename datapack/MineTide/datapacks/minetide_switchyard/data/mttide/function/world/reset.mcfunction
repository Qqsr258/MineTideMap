function mttide:hud/hide
execute as @e[type=#mttide:runners,tag=mt_tide,distance=0..] at @s run function mttide:mob/retire
tag @a[tag=mt_ready] remove mt_ready
tag @a[tag=mt_pick] remove mt_pick
tag @a[tag=mt_goal] remove mt_goal
tag @a[tag=mt_tried] remove mt_tried
tag @a[tag=mt_possible] remove mt_possible
function mttide:world/unclaim
function mttide:world/init
