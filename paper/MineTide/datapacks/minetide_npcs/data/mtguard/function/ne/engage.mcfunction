tag @a[tag=mtg.kitted,tag=mtg.play,tag=!mtg.down,gamemode=!spectator,scores={mtguard.ne=1..},sort=nearest,limit=1,distance=..95] add mtguard.target
tag @a[tag=mtguard.target] add mtj.ne
tag @s add mtguard.active
execute if score @s mtguard.cool matches 1.. run scoreboard players remove @s mtguard.cool 1
tp @s ~ ~ ~ facing entity @a[tag=mtguard.target,limit=1] eyes
execute unless score @s mtguard.cool matches 1.. anchored eyes facing entity @a[tag=mtguard.target,limit=1] eyes positioned ^ ^ ^0.2 run function mtguard:bow/aim {post:"ne"}
tag @a[tag=mtguard.target] remove mtguard.target
