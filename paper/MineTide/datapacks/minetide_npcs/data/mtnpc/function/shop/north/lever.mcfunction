execute unless score #north mtn.gold matches 1.. run return run function mtnpc:market/short_gold
execute unless function mtnpc:items/room_lever run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/lever
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.gold 1
tellraw @s {"translate":"minetide.text.4f34fe931828","fallback":"已购得矿闸拉杆 ×2。","color":"green"}
