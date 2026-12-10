execute as @a[scores={mtn.bl_due=0..}] run function mtnpc:item_hud/show
execute as @a[tag=mtn.item_hud] at @s unless score @s mtn.bl_due matches 0.. run function mtnpc:item_hud/release
