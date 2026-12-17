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
function mttide:world/quota
function mttide:world/split_quota
scoreboard players set #west mt.wave 0
scoreboard players set #east mt.wave 0
scoreboard players operation #first mt.wave = #round mt.wave
scoreboard players operation #first mt.wave %= #two mt.vec
scoreboard players operation #west_max mt.wave = #half mt.wave
scoreboard players operation #east_max mt.wave = #total mt.wave
scoreboard players operation #east_max mt.wave -= #half mt.wave
execute if score #first mt.wave matches 0 run scoreboard players operation #west_max mt.wave >< #east_max mt.wave
scoreboard players operation #pending mt.wave = #total mt.wave
scoreboard players set #merged mt.wave 1
scoreboard players set #cadence mt.wave 0
scoreboard players set #batch mt.wave 1
scoreboard players set #delay mt.wave 8
function mttide:world/claim
scoreboard players set #hud_clock mt.wave 10
execute as @a[x=-32,y=32,z=-32,dx=191,dy=94,dz=191,gamemode=!spectator] at @s run playsound minecraft:block.beacon.activate hostile @s ~ ~ ~ 0.65 0.8
return 1
