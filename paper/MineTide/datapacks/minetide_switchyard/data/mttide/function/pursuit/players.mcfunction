function mttide:field/frame
tag @a[tag=mt_ready] remove mt_ready
execute as @a[x=0,y=64,z=0,dx=127,dy=47,dz=127,gamemode=!creative,gamemode=!spectator,nbt=!{Health:0.0f}] run function mttide:pursuit/player
