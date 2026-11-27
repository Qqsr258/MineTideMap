execute unless score #north mtn.gold matches 3.. run return run function mtnpc:market/short_gold
execute unless function mtnpc:items/room_mace run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/mace
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.gold 3
tellraw @s {"translate":"minetide.text.0c3a987d9885","fallback":"已购得重锤。","color":"green"}
