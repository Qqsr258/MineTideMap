function mtnpc:escape/owner
execute if score #escape_side mtn.sys matches 1 run return run function mtnpc:escape/from_north
execute if score #escape_side mtn.sys matches 2 run return run function mtnpc:escape/from_east
kill @s
