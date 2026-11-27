execute unless score #north_state mtn.sys matches 1..3 if entity @e[tag=mtn.visual.north,limit=1] run kill @e[tag=mtn.visual.north]
execute if score #north_state mtn.sys matches 1..3 run function mtnpc:visual/north/active
