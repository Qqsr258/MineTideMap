scoreboard players set #smiss mt.ai 0
scoreboard players operation #starget mt.ai = @a[tag=mt_goal,distance=0..,limit=1] mt.pid
tag @a[tag=mt_goal] add mt_chased
function mttide:pursuit/follow_player
