execute unless score #active mt.maps matches 5 run return run advancement revoke @s only mtgate:touch/collider_g3_top
advancement revoke @s only mtgate:touch/collider_g3_top
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute at @s unless dimension minecraft:overworld run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,x=-32,y=32,z=-32,dx=191,dy=94,dz=191] run return 0
execute positioned 92.5 80.5 93.5 unless entity @s[distance=..5.5] run return 0
execute unless block 92 80 93 minecraft:lodestone run return 0
execute if score @s mtg.work matches 1.. run function mtgate:work/cancel
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] at @s run return run function mtgate:maps/collider/ctrl/g3/use_lever
scoreboard players set @s mtg.panel 12
scoreboard players operation @s mtg.rev = #collider_g3 mtg.rev
scoreboard players operation @s mtg.beat = #clock mtg.sys
scoreboard players set @s mtg.work 50
execute if entity @s[tag=mtg.asym] run scoreboard players set @s mtg.work 25
function mtgate:work/progress
