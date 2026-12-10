scoreboard players set @s mtguard.cool 22
damage @a[tag=mtguard.target,limit=1] 6 mtguard:sentry_melee by @s
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..18] ~ ~ ~ 0.75 0.8
particle minecraft:sweep_attack ~ ~ ~ 0 0 0 0 1
