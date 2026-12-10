tag @a[tag=mtguard.target] remove mtguard.target
tp @s 75.5 78 56.5 45 0
data merge entity @s {Motion:[0d,0d,0d],Fire:-1s}
scoreboard players set @s mtguard.pace 0
scoreboard players set @s mtguard.node 0
scoreboard players set @s mtguard.cool 0
tag @s remove mtguard.active
