execute if score #north_owner mtn.sys matches 1.. run function mtnpc:forge/check_seat_north
execute unless score #north_owner mtn.sys matches 1.. positioned 49.5 77 140.5 as @a[team=mt_north,scores={mtn.job=1,mtn.time=-1..},distance=..6,limit=1,sort=nearest] at @s run function mtnpc:forge/bind_north
execute positioned 49.5 77 140.5 if loaded ~ ~ ~ run function mtnpc:visual/north/tick
execute if score #east_owner mtn.sys matches 1.. run function mtnpc:forge/check_seat_east
execute unless score #east_owner mtn.sys matches 1.. positioned 111.5 77 140.5 as @a[team=mt_east,scores={mtn.job=2,mtn.time=-1..},distance=..6,limit=1,sort=nearest] at @s run function mtnpc:forge/bind_east
execute positioned 111.5 77 140.5 if loaded ~ ~ ~ run function mtnpc:visual/east/tick
