advancement revoke @s only mtroller:touch_1
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute at @s unless dimension minecraft:overworld run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator] run return 0
execute unless score #installed mt.roll matches 1 run return 0
execute positioned 54.5 79.5 67.5 unless entity @s[distance=..5.5] run return 0
execute at @s anchored eyes facing 54.5 79.5 67.5 anchored feet positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..1.0002] run return 0
execute unless block 54 79 67 minecraft:lodestone run return 0
execute if score #left mt.roll matches 1.. run return 0
execute if score @s mtg.work matches 1.. run function mtgate:work/cancel
execute if items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] at @s run return run function mtroller:open_lever
execute if score @s mtr.hand matches 1.. if score @s mtr.side matches 1 run return 0
scoreboard players set @s mtr.side 1
scoreboard players operation @s mtr.beat = #clock mt.roll
scoreboard players set @s mtr.hand 50
execute if entity @s[tag=mtg.asym] run scoreboard players set @s mtr.hand 25
function mtroller:hand/progress
