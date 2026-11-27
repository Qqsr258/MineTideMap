execute store result storage mtnpc:recall args.id int 1 run scoreboard players get @s mtn.id
function mtnpc:recall/snapshot with storage mtnpc:recall args
execute if score @s mtg.work matches 1.. run function mtgate:work/cancel
execute if score @s mtr.hand matches 1.. run function mtroller:hand/cancel
scoreboard players set @s mtn.recall 160
scoreboard players operation @s mtn.recall_seen = #elapsed mtg.match
function mtgame:burden/glow
function mtnpc:recall/progress
