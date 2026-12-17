function mttide:field/frame
tag @a[tag=mt_ready] remove mt_ready
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!creative,gamemode=!spectator,nbt=!{Health:0.0f}] run function mttide:pursuit/player
