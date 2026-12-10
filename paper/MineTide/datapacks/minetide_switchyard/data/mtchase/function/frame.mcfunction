execute unless score #epoch mt.dgate = #gate_epoch mt.gate run function mttide:shaft/dual/check
scoreboard players add #clock mt.chase 1
execute unless score #live_round mt.chase = #round mt.wave run function mtchase:new_wave
execute if score #wind mt.chase matches 1.. run function mtchase:hit_scan
execute if score #air mt.chase matches 1.. run function mtchase:air_tick
scoreboard players add #beat mt.chase 1
execute if score #clock mt.chase >= #wake mt.chase run function mtchase:refresh
execute if score #beat mt.chase matches 6.. run function mtchase:scan
execute if score #ready mt.chase matches 1 if score #pursuit mt.chase matches 1 as @a[tag=mt_ready,gamemode=!spectator,gamemode=!creative,tag=!mtg.down] run function mtchase:walk_group
