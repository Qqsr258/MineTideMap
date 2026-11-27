execute unless score #east_state mtn.sys matches 1..3 if entity @e[tag=mtn.visual.east,limit=1] run kill @e[tag=mtn.visual.east]
execute if score #east_state mtn.sys matches 1..3 run function mtnpc:visual/east/active
