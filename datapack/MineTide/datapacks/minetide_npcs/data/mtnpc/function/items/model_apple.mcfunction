data merge entity @s {Marker:1b,Invisible:1b,NoGravity:1b,HandDropChances:[0f,0f]}
loot replace entity @s weapon.mainhand loot mtnpc:shop/apple
data modify storage mtnpc:templates entries.apple set from entity @s HandItems[0]
data remove storage mtnpc:templates entries.apple.count
item replace entity @s weapon.mainhand with minecraft:air
kill @s
