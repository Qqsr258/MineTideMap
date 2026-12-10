execute unless score #north mtn.iron matches 3.. run return run function mtnpc:market/short_iron
execute unless function mtnpc:items/room_fishing_rod run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/fishing_rod
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.iron 3
tellraw @s {"translate":"minetide.text.c23a23894891","fallback":"已购得钓鱼竿。","color":"green"}
