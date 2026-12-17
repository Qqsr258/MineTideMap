execute if score #active mt.maps matches 3 run return run function mtgate:maps/fungus/panel/e2_12
execute unless score #active mt.maps matches 2 run return run advancement revoke @s only mtgate:touch/e2_12
advancement revoke @s only mtgate:touch/e2_12
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute at @s unless dimension minecraft:overworld run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,x=0,y=64,z=0,dx=127,dy=47,dz=127] run return 0
execute positioned 75.5 79.5 104.5 unless entity @s[distance=..5.5] run return 0
execute unless block 75 79 104 minecraft:lodestone run return 0
execute at @s anchored eyes facing 75.5 79.5 104.5 anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.0002] run return 0
scoreboard players set #repeat mtg.sys 0
execute if score @s mtg.cool matches 1.. if score @s mtg.last matches 12 run scoreboard players set #repeat mtg.sys 1
scoreboard players set @s mtg.cool 7
scoreboard players set @s mtg.last 12
execute if score @s mtg.work matches 1.. if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] run scoreboard players set #repeat mtg.sys 0
execute if score #repeat mtg.sys matches 1 run return 0
execute if score @s mtg.work matches 1.. if score @s mtg.panel matches 12 unless items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] run return 0
execute if score @s mtg.work matches 1.. run function mtgate:work/cancel
execute if score @s mtr.hand matches 1.. run function mtroller:hand/cancel
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] at @s run return run function mtgate:shaft/e2/use_lever
scoreboard players set @s mtg.panel 12
scoreboard players operation @s mtg.rev = #pair2 mtg.rev
scoreboard players operation @s mtg.beat = #clock mtg.sys
scoreboard players set @s mtg.work 50
execute if entity @s[tag=mtg.asym] run scoreboard players set @s mtg.work 25
function mtgate:work/progress
