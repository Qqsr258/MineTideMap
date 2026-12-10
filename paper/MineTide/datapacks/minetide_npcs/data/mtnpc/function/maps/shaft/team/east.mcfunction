team join mt_east @s
tellraw @s {"translate":"minetide.text.c76a8c9bef78","fallback":"你属于橙队。踏上己方交矿区即可存入矿物。","color":"aqua"}
execute if entity @s[x=40,y=77,z=114,dx=2,dy=2,dz=2] run function mtnpc:team/arrive_east
