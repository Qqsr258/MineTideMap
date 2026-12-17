execute unless score #last_sent mt.chase = #sent mt.wave run function mtchase:new_members
execute unless score #tier_checked mt.chase = #tier mt.wave run function mtchase:strength
scoreboard players add #epoch mt.field 1
tag @a[tag=mt_ready] remove mt_ready
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!creative,gamemode=!spectator,tag=!mtg.down] at @s run function mttide:pursuit/player
scoreboard players set #ready mt.chase 0
execute if entity @a[tag=mt_ready,limit=1] run return run function mtchase:radar_near
execute if score #pursuit mt.chase matches 1 run function mtchase:no_players
