execute store result storage mtnpc:recall args.id int 1 run scoreboard players get @s mtn.id
execute unless function mtnpc:recall/eligible run return run function mtnpc:recall/end
execute unless score @s mtn.recall_seen = #rc_prev mtn.sys run return run function mtnpc:recall/end
scoreboard players operation @s mtn.recall_seen = #elapsed mtg.match
function mtnpc:recall/compare with storage mtnpc:recall args
execute if score #rc_moved mtn.sys matches 1 run return run function mtnpc:recall/moved
scoreboard players remove @s mtn.recall 1
execute if score @s mtn.recall matches 0 run return run function mtnpc:recall/finish
function mtgame:burden/glow
function mtnpc:recall/progress
