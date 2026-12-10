function mttide:shaft/dual/pause
tag @s remove mt_lock_na
tag @s remove mt_lock_nb
tag @s remove mt_lock_ea
tag @s remove mt_lock_eb
tag @s remove mt_biting
tag @s remove mt_tide
function mttide:loot/setup
data merge entity @s {Health:0f,DeathTime:19s}
