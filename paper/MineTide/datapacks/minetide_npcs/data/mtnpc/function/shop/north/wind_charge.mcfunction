scoreboard players set #wind_cost mtn.sys 2
execute if score #active mt.maps matches 4 run scoreboard players set #wind_cost mtn.sys 1
execute unless score #north mtn.iron >= #wind_cost mtn.sys run return run function mtnpc:market/short_iron
execute unless function mtnpc:items/room_wind_charge run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/wind_charge
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players operation #north mtn.iron -= #wind_cost mtn.sys
tellraw @s {"translate":"minetide.text.8172f9c1f4ed","fallback":"已购得风弹。","color":"green"}
