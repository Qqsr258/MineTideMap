execute unless score #north mtn.diamond matches 1.. run return run function mtnpc:market/short_diamond
execute unless function mtnpc:items/room_blink run return run tellraw @s {"translate":"minetide.text.67619ee46f43","fallback":"背包放不下整份商品，请先腾出空间。","color":"red"}
execute store result score #delivered mtn.sys run loot give @s loot mtnpc:shop/blink
execute unless score #delivered mtn.sys matches 1.. run return 0
scoreboard players remove #north mtn.diamond 1
tellraw @s {"translate":"minetide.text.81b3556df0e2","fallback":"已购得瞬移。","color":"green"}
