execute on origin run tag @s add mtn.escape_owner
execute if score #phase mtg.match matches 1 positioned ~-4.125 ~-2 ~-4.125 as @a[tag=mtg.play,tag=!mtn.escape_owner,gamemode=!spectator,team=mt_north,dx=7.25,dy=3.25,dz=7.25] positioned ~4.125 ~2 ~4.125 if entity @s[distance=..3.99999999] run effect give @s minecraft:blindness 3 1 true
execute on origin run tag @s remove mtn.escape_owner
kill @s
