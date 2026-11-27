execute if score #resume mt.wave matches 1.. run return run function mttide:world/warmup
scoreboard players add #age mt.wave 1
execute unless entity @a[x=0,y=64,z=0,dx=127,dy=47,dz=127,gamemode=!spectator] if score #demo mt.wave matches 0 run scoreboard players add #empty mt.wave 1
execute if entity @a[x=0,y=64,z=0,dx=127,dy=47,dz=127,gamemode=!spectator] run scoreboard players set #empty mt.wave 0
execute if score #empty mt.wave matches 200.. run scoreboard players set #pending mt.wave 0
execute if score #age mt.wave matches 4200.. unless entity @e[type=#mttide:runners,tag=mt_tide,distance=0..] run return run function mttide:world/cancel
execute if score #pending mt.wave matches 1.. run scoreboard players remove #delay mt.wave 1
execute if score #pending mt.wave matches 1.. if score #delay mt.wave matches ..0 run function mttide:spawn/try
function mttide:pursuit/players
function mttide:physics/begin
function mttide:squad/frame
execute if score #native_frame mt.vec matches 1 run function mttide:physics/end
execute store result score #alive mt.wave if entity @e[type=#mttide:runners,tag=mt_tide,distance=0..]
execute if score #pending mt.wave matches 0 if score #alive mt.wave matches 0 run function mttide:world/finish
