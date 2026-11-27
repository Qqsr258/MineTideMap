team join mt_east @s
tellraw @s {"translate":"minetide.text.fcd4db91ed61","fallback":"你属于东翼。在己方交矿区潜行可存入矿物。","color":"aqua"}
execute if entity @s[x=39,y=77,z=23,dx=2,dy=2,dz=2] run function mtnpc:team/arrive_east
