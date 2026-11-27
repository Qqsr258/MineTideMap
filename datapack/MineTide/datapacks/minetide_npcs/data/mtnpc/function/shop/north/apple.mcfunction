execute unless score #north mtn.gold matches 1.. run return run function mtnpc:market/short_gold
execute unless function mtnpc:items/room_apple run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/apple
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.gold 1
tellraw @s {"translate":"minetide.text.3048b008144b","fallback":"已购得金苹果。","color":"green"}
