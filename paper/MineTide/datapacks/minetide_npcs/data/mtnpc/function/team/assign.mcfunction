execute if score @s mtn.job matches 1 run return run function mtnpc:team/north
execute if score @s mtn.job matches 2 run return run function mtnpc:team/east
execute store result score #nsize mtn.sys run team list mt_north
execute store result score #esize mtn.sys run team list mt_east
execute if score #esize mtn.sys < #nsize mtn.sys run return run function mtnpc:team/east
function mtnpc:team/north
