execute unless score #north mtn.iron matches 1.. run return run function mtnpc:market/short_iron
execute unless function mtnpc:items/room_steak run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/steak
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.iron 1
tellraw @s {"translate":"minetide.text.aa29e90ccce7","fallback":"已购得牛排 ×3。","color":"green"}
