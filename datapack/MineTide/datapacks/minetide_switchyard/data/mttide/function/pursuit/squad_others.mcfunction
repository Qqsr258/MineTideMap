execute as @e[type=#mttide:runners,tag=mt_possible,distance=0..] unless score @s mt.mode matches 2 run tag @s add mt_pick
execute as @e[type=#mttide:runners,tag=mt_possible,distance=0..,scores={mt.mode=2}] if score @s mt.runner < #runner mt.ai run tag @s add mt_pick
function mttide:pursuit/try_choices
