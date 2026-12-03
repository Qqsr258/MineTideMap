execute if entity @a[scores={mtn.wind_used=1..}] run return 1
execute if entity @e[type=minecraft:wind_charge,x=0,y=64,z=0,dx=127,dy=47,dz=127] run return 1
execute as @a[tag=mtg.play] if items entity @s hotbar.* minecraft:wind_charge run return 1
execute as @a[tag=mtg.play] if items entity @s weapon.offhand minecraft:wind_charge run return 1
execute as @a[tag=mtg.play] if items entity @s inventory.* minecraft:wind_charge run return 1
return 0
