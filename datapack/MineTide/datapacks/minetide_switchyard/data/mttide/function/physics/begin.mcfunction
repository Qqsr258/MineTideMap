scoreboard players set #native_frame mt.vec 0
execute if score #retry_frame mt.vec matches 1.. run return run scoreboard players remove #retry_frame mt.vec 1
data remove storage mttide:physics ready
advancement grant @a[distance=0..,limit=1] only mttide:physics/read
advancement revoke @a[distance=0..,limit=1] only mttide:physics/read
execute store success score #native_frame mt.vec if data storage mttide:physics ready
execute if score #native_frame mt.vec matches 0 run scoreboard players set #retry_frame mt.vec 100
