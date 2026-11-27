execute unless score #north mtn.diamond matches 2.. run return run function mtnpc:market/short_diamond
execute unless function mtnpc:items/room_recall run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/recall
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.diamond 2
tellraw @s {"translate":"minetide.text.d130e8d21458","fallback":"已购得回城卷轴。","color":"green"}
