execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
scoreboard players set #active mt.wave 1
scoreboard players add #round mt.wave 1
function mttide:squad/reset
execute if score #phase mtg.match matches 1 run function mttide:world/strength
scoreboard players set #age mt.wave 0
scoreboard players set #empty mt.wave 0
scoreboard players set #arrived mt.wave 0
scoreboard players set #sent mt.wave 0
scoreboard players set #stranded mt.wave 0
scoreboard players set #hits mt.wave 0
scoreboard players set #tries mt.wave 0
scoreboard players set #alive mt.wave 0
scoreboard players set #resume mt.wave 0
scoreboard players set #wait mt.wave 0
scoreboard players set #port1 mt.wave 0
scoreboard players set #port2 mt.wave 0
scoreboard players set #port3 mt.wave 0
function mttide:world/quota
scoreboard players operation #half mt.wave = #total mt.wave
scoreboard players operation #total mt.wave += #half mt.wave
scoreboard players set #slot mt.wave 0
scoreboard players add #fnorth mt.wave 0
scoreboard players add #fnorth mt.wave 1
scoreboard players operation #fnorth mt.wave %= #two mt.vec

scoreboard players operation #pending mt.wave = #total mt.wave
scoreboard players set #merged mt.wave 1
scoreboard players set #cadence mt.wave 0
scoreboard players set #batch mt.wave 1
scoreboard players set #delay mt.wave 8
scoreboard players set #mouth mt.wave 2
scoreboard players set #exit mt.wave 2

scoreboard players set #hud_clock mt.wave 10
execute as @a[x=0,y=64,z=0,dx=159,dy=63,dz=159,gamemode=!spectator] at @s run playsound minecraft:block.beacon.activate hostile @s ~ ~ ~ 0.65 0.8
return 1
