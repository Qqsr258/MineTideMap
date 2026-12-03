data merge entity @s {Invisible:1b,Marker:1b,NoGravity:1b,HandItems:[{},{}],HandDropChances:[0f,0f]}
data modify entity @s HandItems[0] set from storage mtnpc:crossbow item
item modify entity @s weapon.mainhand mtgame:convert_old_bow
execute if items entity @s weapon.mainhand minecraft:crossbow run data modify storage mtnpc:crossbow item set from entity @s HandItems[0]
function mtnpc:forge/clear_stage
