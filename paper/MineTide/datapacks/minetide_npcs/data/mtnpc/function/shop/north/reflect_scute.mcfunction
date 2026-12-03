execute unless function mtnpc:reflect/available run return 0
execute unless score #north mtn.gold matches 4.. run return run function mtnpc:market/short_gold
execute unless function mtnpc:items/room_reflect_scute run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/reflect_scute
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.gold 4
tellraw @s {"translate":"minetide.text.10863882bb4a","fallback":"已购得反伤鳞甲。","color":"green"}
