tag @s add mtn.escape_seen
function mtnpc:escape/owner
execute if score #escape_side mtn.sys matches 1 run data modify entity @s Item.components."minecraft:potion_contents".custom_color set value 7952297
execute if score #escape_side mtn.sys matches 2 run data modify entity @s Item.components."minecraft:potion_contents".custom_color set value 7952298
