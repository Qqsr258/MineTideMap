scoreboard players remove #north_beat mtn.sys 2
scoreboard players add b4fee227-0495-5317-8aeb-f783d0e1673f mtn.sys 1
execute if score b4fee227-0495-5317-8aeb-f783d0e1673f mtn.sys matches 1 run function mtnpc:visual/north/raise
execute if score b4fee227-0495-5317-8aeb-f783d0e1673f mtn.sys matches 9 run function mtnpc:visual/north/strike
execute if score b4fee227-0495-5317-8aeb-f783d0e1673f mtn.sys matches 12 run function mtnpc:visual/north/rebound
execute if score b4fee227-0495-5317-8aeb-f783d0e1673f mtn.sys matches 16.. run scoreboard players set b4fee227-0495-5317-8aeb-f783d0e1673f mtn.sys 0
