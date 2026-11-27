execute unless score #north mtn.gold matches 2.. run return run function mtnpc:market/short_gold
execute unless function mtnpc:items/room_stone_axe run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/stone_axe
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.gold 2
tellraw @s {"translate":"minetide.text.23c9af7f5d60","fallback":"已购得石斧。","color":"green"}
