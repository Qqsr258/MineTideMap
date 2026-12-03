execute unless score #north mtn.iron matches 5.. run return run function mtnpc:market/short_iron
execute unless function mtnpc:items/room_crossbow run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/crossbow
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.iron 5
tellraw @s {"translate":"minetide.text.de6a2faaa7a7","fallback":"已购得弩。","color":"green"}
