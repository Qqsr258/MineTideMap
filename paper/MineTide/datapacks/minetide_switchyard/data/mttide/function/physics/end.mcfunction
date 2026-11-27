advancement grant @a[distance=0..,limit=1] only mttide:physics/write
advancement revoke @a[distance=0..,limit=1] only mttide:physics/write
execute if data storage mttide:physics ready as @e[type=#mttide:runners,tag=mt_tide,distance=0..] run function mttide:physics/flush_one
data remove storage mttide:physics ready
scoreboard players set #native_frame mt.vec 0
scoreboard players set #native_body mt.vec 0
