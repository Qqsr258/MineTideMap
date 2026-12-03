execute as @a[scores={mtn.ref_refund=1..}] run function mtnpc:reflect/refund
execute as @a[scores={mtn.ref_end=0..}] at @s unless function mtnpc:reflect/active run scoreboard players reset @s mtn.ref_end
