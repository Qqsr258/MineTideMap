scoreboard players set #hud_clock mt.wave 0
execute unless score #site mtg.sys matches 1 if score #hud_on mt.wave matches 1 run function mttide:hud/hide
execute unless score #site mtg.sys matches 1 run return 0
execute as @a[x=0,y=64,z=0,dx=127,dy=47,dz=127,gamemode=!spectator] at @s if function mtgate:work/eligible run tag @s add mttide.viewer
execute if score #active mt.wave matches 1 run function mttide:hud/active
execute unless score #active mt.wave matches 1 run function mttide:hud/wait
bossbar set mttide:cycle players @a[tag=mttide.viewer]
bossbar set mttide:cycle visible true
tag @a[tag=mttide.viewer] remove mttide.viewer
scoreboard players set #hud_on mt.wave 1
