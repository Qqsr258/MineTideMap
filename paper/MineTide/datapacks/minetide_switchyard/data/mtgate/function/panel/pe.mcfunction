execute if score #active mt.maps matches 4 run return run function mtgate:maps/reactor/panel/pe
advancement revoke @s only mtgate:touch/pe
execute if score #phase mtg.match = #phase mtg.match unless score #phase mtg.match matches 1 run return 0
execute if score #phase mtg.match matches 1 unless entity @s[type=minecraft:player,tag=mtg.play] run return 0
execute if score #phase mtg.match matches 1 unless entity @s[team=mt_north] unless entity @s[team=mt_east] run return 0
execute if score #phase mtg.match matches 1 unless score @s mtg.round = #round mtg.match run return 0
execute if score @s mtn.recall matches 1.. run return 0
execute at @s unless predicate mtgame:arena run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,x=0,y=64,z=0,dx=127,dy=47,dz=127] run return 0
execute positioned 84.5 79.5 113.5 unless entity @s[distance=..5.5] run return 0
execute unless block 84 79 113 minecraft:lodestone run return 0
scoreboard players set #repeat mtg.sys 0
execute if score @s mtg.cool matches 1.. if score @s mtg.last matches 18 run scoreboard players set #repeat mtg.sys 1
scoreboard players set @s mtg.cool 7
scoreboard players set @s mtg.last 18
execute if score #repeat mtg.sys matches 1 run return 0
execute unless items entity @s weapon.mainhand minecraft:echo_shard[minecraft:custom_data~{mtgate:"switchyard_pull"}] run return run function mtgate:feedback/tool
execute if score @s mtg.work matches 1.. run function mtgate:work/cancel
execute if score @s mtr.hand matches 1.. run function mtroller:hand/cancel
execute at @s unless function mtgate:portal/e run return 0
function mtgate:tool/spend
return 1
