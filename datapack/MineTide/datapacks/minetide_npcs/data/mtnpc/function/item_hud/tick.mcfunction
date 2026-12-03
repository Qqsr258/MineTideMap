execute as @a[scores={mtn.bl_due=0..}] run function mtnpc:item_hud/show
execute as @a[scores={mtn.ref_end=0..}] unless score @s mtn.bl_due matches 0.. run function mtnpc:item_hud/show
execute as @a[tag=mtn.item_hud] at @s unless score @s mtn.bl_due matches 0.. unless score @s mtn.ref_end matches 0.. run function mtnpc:item_hud/release
